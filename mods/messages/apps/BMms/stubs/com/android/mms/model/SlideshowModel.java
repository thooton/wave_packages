// Compile-time stub only (NOT packaged).
package com.android.mms.model;

import android.content.Context;
import android.net.Uri;
import com.google.android.mms.MmsException;
import com.google.android.mms.pdu.PduBody;

public class SlideshowModel {
    public static SlideshowModel createFromMessageUri(Context c, Uri uri) throws MmsException { return null; }
    public static PduBody getPduBody(Context c, Uri uri) throws MmsException { return null; }
    public PduBody makeCopy() { return null; }
    public boolean waveIMessageOnly;
    public int getTotalMessageSize() { return 0; }
    public PduBody toPduBody() { return null; }
    public boolean isSimple() { return false; }
    public SlideModel get(int location) { return null; }
}
