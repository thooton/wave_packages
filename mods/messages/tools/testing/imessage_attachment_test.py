#!/usr/bin/env python3
"""Host regression: scoped composer checks, unchanged MMS and loopback media uploads."""
import pathlib
import shutil
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2] / "apps/BMms"
JAVA = ROOT / "java/com/android/mms"
SMALI = ROOT / "apktool/smali/com/android/mms"

# Minimal stand-ins, not assertions about Android's real provider/UI behavior.
STUBS = {
    "android.app.Activity": "public class Activity extends android.content.Context {}",
    "android.content.Context": """public class Context {
        private final ContentResolver resolver = new ContentResolver();
        public ContentResolver getContentResolver() { return resolver; }
    }""",
    "android.content.ContentResolver": """public class ContentResolver {
        public String messageClass;
        public android.database.Cursor query(android.net.Uri uri, String[] cols, String s, String[] a, String o) {
            return new android.database.Cursor(messageClass);
        }
    }""",
    "android.database.Cursor": """public class Cursor implements AutoCloseable {
        private final String value;
        public Cursor(String value) { this.value = value; }
        public boolean moveToFirst() { return true; }
        public String getString(int index) { return value; }
        public void close() {}
    }""",
    "android.net.Uri": "public class Uri {}",
    "android.os.Looper": """public class Looper {
        private static final Looper MAIN = new Looper();
        private static final Thread THREAD = Thread.currentThread();
        public static Looper myLooper() { return Thread.currentThread() == THREAD ? MAIN : null; }
        public static Looper getMainLooper() { return MAIN; }
    }""",
    "com.android.mms.ExceedMessageSizeException": """public class ExceedMessageSizeException extends RuntimeException {
        public ExceedMessageSizeException(String message) { super(message); }
    }""",
    "com.android.mms.data.WorkingMessage": """public class WorkingMessage {
        private final com.android.mms.model.SlideshowModel slide = new com.android.mms.model.SlideshowModel();
        private final int carrier;
        int current, added;
        WorkingMessage(int added, int carrier) { this.added = added; this.carrier = carrier; }
        public com.android.mms.model.SlideshowModel getSlideshow() { return slide; }
        public boolean hasAttachment() { return current > 0; }
        int waveSetAttachment(int type, android.net.Uri uri, boolean append) {
            try {
                if (!WaveIMessageAttachments.checkAttachmentSize(current, added)
                        && current + added + 1024 > carrier) return -2;
                current += added;
                return 0;
            } catch (com.android.mms.ExceedMessageSizeException e) { return -2; }
        }
    }""",
    "com.android.mms.model.SlideshowModel": """public class SlideshowModel {
        public boolean waveIMessageOnly;
    }""",
    "com.android.mms.ui.ComposeMessageActivity": """public class ComposeMessageActivity extends android.app.Activity {
        public boolean iMessage;
        public boolean waveCanUseIMessage() { return iMessage; }
    }""",
    "com.google.android.mms.pdu.SendReq": """public class SendReq {
        private byte[] value;
        public byte[] getMessageClass() { return value; }
        public void setMessageClass(byte[] value) { this.value = value; }
    }""",
}


def run(*cmd):
    subprocess.run(cmd, check=True, timeout=60)


def check_hooks():
    stock = (SMALI / "model/CarrierContentRestriction.smali").read_text()
    assert stock.index("->checkAttachmentSize(II)Z") < stock.index("->getMaxMessageSize()I")
    composer = (SMALI / "ui/ComposeMessageActivity.smali").read_text()
    # Both normal photo result branches (camera and gallery) dispatch addImageAsync,
    # not the synchronous entry point. The wrapper has to run before dispatch.
    results = composer.split(".method protected onActivityResult(", 1)[1].split(".end method", 1)[0]
    assert results.count("->addImageAsync(Landroid/net/Uri;Z)V") == 2
    for media in ("Image", "Video"):
        worker = composer.split(f".method private add{media}Async(", 1)[1].split(".end method", 1)[0]
        assert worker.index("->wrapAsyncAttachment(") < worker.index("->runAsync(")
    assert "->checkAttachmentSend(" in composer
    working = (SMALI / "data/WorkingMessage.smali").read_text()
    assert working.count("WaveIMessageAttachments;->write(") == 2 and "->restore(" in working
    tx = (SMALI / "transaction/SendTransaction.smali").read_text()
    assert tx.index("->interceptMms(") < tx.index("Lcom/google/android/mms/pdu/PduComposer;->make()")
    sender = (JAVA / "transaction/WaveIMessageSend.java").read_text().split("public static Uri interceptMms", 1)[1]
    assert sender.index("if (only) {") < sender.index("throw new IllegalStateException(feedback);")
    assert "if (IMSG_FAILED_MMS.remove(uri) && !only) return null;" in sender
    retry = (SMALI / "transaction/RetryScheduler.smali").read_text()
    assert "if-nez v4, :cond_8\n\n    :wave_stock_retry" in retry
    assert "->setCarrierMessageClass(" in (SMALI / "transaction/MmsMessageSender.smali").read_text()


def main():
    check_hooks()
    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = pathlib.Path(tmpdir)
        for name, code in STUBS.items():
            path = tmp.joinpath(*name.split(".")).with_suffix(".java")
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(f"package {name.rsplit('.', 1)[0]};\n{code}\n")
        harness = pathlib.Path(__file__).with_name("attachments") / "AttachmentHostTest.java"
        run("javac", "--release", "8", "-d", str(tmp), *map(str, tmp.rglob("*.java")), str(harness),
            str(JAVA / "data/WaveIMessageAttachments.java"), *map(str, (JAVA / "wave/imsg").glob("*.java")))
        java = ["java", "-cp", str(tmp)]
        files = []
        if shutil.which("ffmpeg"):
            args = ["ffmpeg", "-nostdin", "-loglevel", "error", "-filter_threads", "1", "-f", "lavfi"]
            photo, video, audio = [str(tmp / file) for file in ("photo.jpg", "video.mp4", "song.mp3")]
            run(*args, "-i", "testsrc2=s=2560x1920,noise=alls=35:all_seed=3", "-frames:v", "1", "-q:v", "2", photo)
            run(*args, "-i", "testsrc2=s=640x480:d=10,noise=alls=20:all_seed=3", "-c:v", "mpeg4", "-q:v", "4", video)
            run(*args, "-i", "sine=f=440:d=30", "-c:a", "libmp3lame", "-b:a", "128k", audio)
            key = str(tmp / "localhost.p12")
            run("keytool", "-genkeypair", "-keyalg", "EC", "-alias", "localhost", "-validity", "2",
                "-dname", "CN=localhost", "-ext", "SAN=dns:localhost", "-keystore", key, "-storepass", "changeit")
            java += [f"-Djavax.net.ssl.keyStore={key}", "-Djavax.net.ssl.keyStorePassword=changeit",
                     f"-Djavax.net.ssl.trustStore={key}", "-Djavax.net.ssl.trustStoreType=PKCS12",
                     "-Djavax.net.ssl.trustStorePassword=changeit"]
            files = [photo, video, audio]
            print("Fixture sizes:", ", ".join(f"{pathlib.Path(p).name} {pathlib.Path(p).stat().st_size} B" for p in files),
                  flush=True)
        else:
            print("SKIP: no ffmpeg; running attachment policy tests without loopback media fixtures")
        run(*java, "com.android.mms.data.AttachmentHostTest", *files)


if __name__ == "__main__":
    main()
