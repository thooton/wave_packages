package com.print.xp3;

import android.graphics.PointF;
import com.tom_roush.pdfbox.cos.COSName;
import com.tom_roush.pdfbox.io.MemoryUsageSetting;
import com.tom_roush.pdfbox.pdmodel.PDDocument;
import com.tom_roush.pdfbox.pdmodel.PDPage;
import com.tom_roush.pdfbox.pdmodel.PDPageContentStream;
import com.tom_roush.pdfbox.pdmodel.common.PDRectangle;
import com.tom_roush.pdfbox.pdmodel.documentinterchange.markedcontent.PDPropertyList;
import com.tom_roush.pdfbox.pdmodel.fixup.processor.AcroFormDefaultsProcessor;
import com.tom_roush.pdfbox.pdmodel.interactive.annotation.PDAnnotation;
import com.tom_roush.pdfbox.pdmodel.interactive.annotation.PDAnnotationWidget;
import com.tom_roush.pdfbox.pdmodel.interactive.annotation.PDAppearanceStream;
import com.tom_roush.pdfbox.pdmodel.interactive.form.PDAcroForm;
import com.tom_roush.pdfbox.pdmodel.interactive.form.PDButton;
import com.tom_roush.pdfbox.pdmodel.interactive.form.PDChoice;
import com.tom_roush.pdfbox.pdmodel.interactive.form.PDField;
import com.tom_roush.pdfbox.pdmodel.interactive.form.PDVariableText;
import com.tom_roush.pdfbox.util.Matrix;
import java.io.File;
import java.io.IOException;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Compiles the printable annotation layer into ordinary page content. Runs only in :check. */
final class PdfFlatten {
    private PdfFlatten() {}

    static final class Unsupported extends IOException {
        Unsupported(String message) {
            super(message);
        }
    }

    static boolean write(File input, File output) throws IOException {
        // Keep stream data off the heap on the Sonim and cap scratch storage.
        MemoryUsageSetting memory = MemoryUsageSetting.setupMixed(4L << 20, 96L << 20)
            .setTempDir(output.getParentFile());
        try (PDDocument doc = PDDocument.load(input, memory)) {
            PDAcroForm form = doc.getDocumentCatalog().getAcroForm(null);
            Set<PDAnnotationWidget> populated = new HashSet<>();
            if (form != null) {
                if (form.xfaIsDynamic()) throw new Unsupported("Dynamic XFA forms can't be printed");
                // Keep authored appearances unless the document requests regeneration.
                // For populated text/choice fields, also recover a missing appearance without that flag.
                new AcroFormDefaultsProcessor(doc).process();
                for (PDField field : form.getFieldTree()) {
                    if (!hasValue(field)) continue;
                    boolean visible = false;
                    boolean missing = false;
                    for (PDAnnotationWidget widget : field.getWidgets()) {
                        if (!printable(widget) || !hasArea(widget.getRectangle())) continue;
                        populated.add(widget);
                        visible = true;
                        if (widget.getNormalAppearanceStream() == null) missing = true;
                    }
                    if (visible && field instanceof PDVariableText && (missing || form.getNeedAppearances())) {
                        form.refreshAppearances(Collections.singletonList(field));
                    }
                }
            }
            boolean changed = false;
            for (PDPage page : doc.getPages()) {
                List<PDAnnotation> annotations = page.getAnnotations();
                PDPageContentStream content = null;
                try {
                    for (PDAnnotation annotation : annotations) {
                        if (!printable(annotation) || !hasArea(annotation.getRectangle())) continue;
                        PDAppearanceStream appearance = annotation.getNormalAppearanceStream();
                        if (appearance == null && !(annotation instanceof PDAnnotationWidget)) {
                            annotation.constructAppearances(doc);
                            appearance = annotation.getNormalAppearanceStream();
                        }
                        Matrix place = placement(annotation.getRectangle(), appearance);
                        if (place == null) {
                            if (populated.contains(annotation) || appearance != null) {
                                throw new Unsupported("A PDF field or annotation has no printable appearance");
                            }
                            continue;
                        }
                        if (content == null) {
                            content = new PDPageContentStream(doc, page, PDPageContentStream.AppendMode.APPEND,
                                true, true);
                        }
                        PDPropertyList layer = annotation.getOptionalContent();
                        if (layer != null) content.beginMarkedContent(COSName.OC, layer);
                        content.saveGraphicsState();
                        content.transform(place);
                        content.drawForm(appearance);
                        content.restoreGraphicsState();
                        if (layer != null) content.endMarkedContent();
                        changed = true;
                    }
                } finally {
                    if (content != null) content.close();
                }
            }
            if (!changed) return false;
            if (doc.isEncrypted()) throw new Unsupported("An encrypted form can't be prepared for printing");
            // The spool PDF is static: the printer must not draw the same layer again.
            for (PDPage page : doc.getPages()) page.setAnnotations(Collections.emptyList());
            doc.getDocumentCatalog().setAcroForm(null);
            doc.save(output);
            return true;
        }
    }

    private static boolean hasValue(PDField field) {
        if (field instanceof PDChoice) return !((PDChoice) field).getValue().isEmpty();
        String value = field.getValueAsString();
        return value != null && !value.isEmpty() && !(field instanceof PDButton && "Off".equals(value));
    }

    private static boolean printable(PDAnnotation annotation) {
        return annotation.isPrinted() && !annotation.isHidden() && !annotation.isInvisible()
            && !"Popup".equals(annotation.getSubtype());
    }

    private static boolean hasArea(PDRectangle rect) {
        return rect != null && rect.getWidth() > 0 && rect.getHeight() > 0;
    }

    /** Map the bounds of the appearance, after its own /Matrix, to the annotation's /Rect. */
    private static Matrix placement(PDRectangle rect, PDAppearanceStream appearance) {
        if (!hasArea(rect) || appearance == null) return null;
        PDRectangle box = appearance.getBBox();
        if (!hasArea(box)) return null;
        Matrix matrix = appearance.getMatrix();
        PointF[] corners = {
            matrix.transformPoint(box.getLowerLeftX(), box.getLowerLeftY()),
            matrix.transformPoint(box.getLowerLeftX(), box.getUpperRightY()),
            matrix.transformPoint(box.getUpperRightX(), box.getLowerLeftY()),
            matrix.transformPoint(box.getUpperRightX(), box.getUpperRightY())
        };
        float left = corners[0].x, bottom = corners[0].y, right = left, top = bottom;
        for (PointF point : corners) {
            left = Math.min(left, point.x);
            bottom = Math.min(bottom, point.y);
            right = Math.max(right, point.x);
            top = Math.max(top, point.y);
        }
        float sx = rect.getWidth() / (right - left), sy = rect.getHeight() / (top - bottom);
        float tx = rect.getLowerLeftX() - left * sx, ty = rect.getLowerLeftY() - bottom * sy;
        if (!(sx > 0 && sy > 0) || !Float.isFinite(sx) || !Float.isFinite(sy)
            || !Float.isFinite(tx) || !Float.isFinite(ty)) return null;
        return new Matrix(sx, 0, 0, sy, tx, ty);
    }
}
