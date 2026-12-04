package com.flashlight.xp3;

import android.app.Activity;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

public final class ToggleActivity extends Activity {
    private static final String TAG = "Flashlight";

    @Override protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try {
            CameraManager cameras = getApplicationContext().getSystemService(CameraManager.class);
            if (cameras == null) return;
            for (String id : cameras.getCameraIdList()) {
                CameraCharacteristics info = cameras.getCameraCharacteristics(id);
                if (Integer.valueOf(CameraCharacteristics.LENS_FACING_BACK).equals(
                        info.get(CameraCharacteristics.LENS_FACING))
                        && Boolean.TRUE.equals(info.get(CameraCharacteristics.FLASH_INFO_AVAILABLE))) {
                    new Toggle(cameras, id).start();
                    return;
                }
            }
        } catch (CameraAccessException | IllegalArgumentException | SecurityException e) {
            Log.w(TAG, "Cannot find the rear flashlight", e);
        } finally {
            // NoDisplay activities must finish before Android resumes them.
            finish();
        }
    }

    private static final class Toggle extends CameraManager.TorchCallback {
        private final CameraManager cameras;
        private final String id;
        private final Handler handler = new Handler(Looper.getMainLooper());
        private final Runnable timeout = this::stop;
        private boolean done;

        Toggle(CameraManager cameras, String id) {
            this.cameras = cameras;
            this.id = id;
        }

        void start() {
            // Registration reports the existing state, even if another app set it.
            cameras.registerTorchCallback(this, handler);
            handler.postDelayed(timeout, 2000);
        }

        private void stop() {
            done = true;
            handler.removeCallbacks(timeout);
            cameras.unregisterTorchCallback(this);
        }

        @Override public void onTorchModeChanged(String cameraId, boolean enabled) {
            if (done || !id.equals(cameraId)) return;
            stop();
            try {
                cameras.setTorchMode(id, !enabled);
            } catch (CameraAccessException | IllegalArgumentException | SecurityException e) {
                Log.w(TAG, "Cannot toggle the flashlight", e);
            }
        }

        @Override public void onTorchModeUnavailable(String cameraId) {
            if (!done && id.equals(cameraId)) stop();
        }
    }
}
