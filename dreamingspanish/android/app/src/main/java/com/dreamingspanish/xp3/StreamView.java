package com.dreamingspanish.xp3;

import android.content.Context;
import android.view.SurfaceHolder;
import android.view.SurfaceView;

/** The lesson's picture, as large as fits. The lesson itself goes on without it. */
final class StreamView extends SurfaceView implements SurfaceHolder.Callback {

    private final Lesson lesson;
    private int videoWidth;
    private int videoHeight;

    StreamView(Context context, Lesson lesson) {
        super(context);
        this.lesson = lesson;
        getHolder().addCallback(this);
    }

    void size(int width, int height) {
        if (width <= 0 || height <= 0 || width == videoWidth && height == videoHeight) return;
        videoWidth = width;
        videoHeight = height;
        getHolder().setFixedSize(width, height);
        requestLayout();
    }

    @Override
    public void surfaceCreated(SurfaceHolder holder) {
        lesson.show(holder);
    }

    @Override
    public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {}

    @Override
    public void surfaceDestroyed(SurfaceHolder holder) {
        lesson.hide(holder);
    }

    /** As large as fits, in the video's own shape. */
    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getSize(widthSpec);
        int height = MeasureSpec.getSize(heightSpec);
        if (videoWidth > 0 && videoHeight > 0) {
            if ((long) videoWidth * height > (long) width * videoHeight) height = width * videoHeight / videoWidth;
            else width = height * videoWidth / videoHeight;
        }
        setMeasuredDimension(width, height);
    }
}
