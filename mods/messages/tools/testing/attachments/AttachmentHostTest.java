package com.android.mms.data;

import android.net.Uri;
import com.android.mms.ui.ComposeMessageActivity;
import com.android.mms.wave.imsg.Frame;
import com.android.mms.wave.imsg.MediaClient;
import com.google.android.mms.pdu.SendReq;

import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.concurrent.FutureTask;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLServerSocket;
import javax.net.ssl.SSLServerSocketFactory;
import javax.net.ssl.SSLSocket;

/** Runs the real attachment helper and media client with a fake stock model and TLS peer. */
public final class AttachmentHostTest {
    private static final int MMS_LIMIT = 300 * 1024;
    private static final int IMSG_LIMIT = MediaClient.OUTGOING_MESSAGE_LIMIT;
    private static final String TOKEN = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef";
    private static final Uri URI = new Uri();

    public static void main(String[] args) throws Exception {
        ComposeMessageActivity composer = new ComposeMessageActivity();
        for (int type = 1; type <= 3; type++) {
            int size = args.length == 0 ? 900 * 1024 : (int) Files.size(Paths.get(args[type - 1]));
            check(size > MMS_LIMIT && size < IMSG_LIMIT, "representative file size");
            WorkingMessage draft = new WorkingMessage(size, MMS_LIMIT);
            composer.iMessage = false;
            check(WaveIMessageAttachments.attach(draft, composer, type, URI, true) == -2,
                    "MMS still rejects large attachment, type " + type);
            check(!draft.getSlideshow().waveIMessageOnly, "MMS draft must not be marked");
            composer.iMessage = true;
            int mediaType = type;
            if (type == 1 || type == 2) {
                check(attachAsync(composer, draft, mediaType) == 0,
                        "picker worker uses the captured iMessage route, type " + mediaType);
            } else {
                check(WaveIMessageAttachments.attach(draft, composer, type, URI, true) == 0,
                        "iMessage accepts existing media, type " + type);
            }
            SendReq req = new SendReq();
            WaveIMessageAttachments.write(draft.getSlideshow(), req);
            check(WaveIMessageAttachments.isIMessageOnly(req), "draft persists iMessage-only route");
            byte[] carrier = {1};
            WaveIMessageAttachments.setCarrierMessageClass(req, carrier);
            check(WaveIMessageAttachments.isIMessageOnly(req), "outbox preparation preserves the route");
            composer.getContentResolver().messageClass = WaveIMessageAttachments.MESSAGE_CLASS;
            WorkingMessage reopened = new WorkingMessage(size, MMS_LIMIT);
            WaveIMessageAttachments.restore(composer, URI, reopened.getSlideshow());
            check(reopened.getSlideshow().waveIMessageOnly, "retry restores iMessage-only route without host");
        }
        // The missing photo hook also affected photos small enough to attach as MMS:
        // they were accepted but were not marked iMessage-only if the connection dropped.
        WorkingMessage small = new WorkingMessage(16 * 1024, MMS_LIMIT);
        composer.iMessage = true;
        check(attachAsync(composer, small, 1) == 0 && small.getSlideshow().waveIMessageOnly,
                "small photo stays iMessage-only after disconnect");
        WorkingMessage carrierPhoto = new WorkingMessage(16 * 1024, MMS_LIMIT);
        check(attachAsync(composer, carrierPhoto, 1) == 0 && !carrierPhoto.getSlideshow().waveIMessageOnly,
                "ordinary MMS photo stays on the carrier path");
        check(attachAsync(composer, new WorkingMessage(MMS_LIMIT, MMS_LIMIT), 1) == -2,
                "ordinary MMS photo still requests resizing above the carrier limit");
        composer.iMessage = true;
        check(attachAsync(composer, new WorkingMessage(IMSG_LIMIT + 1, MMS_LIMIT), 1)
                == WaveIMessageAttachments.LIMIT_ERROR, "oversized iMessage photo does not request MMS resizing");
        composer.iMessage = true;
        WorkingMessage boundary = new WorkingMessage(IMSG_LIMIT, MMS_LIMIT);
        check(WaveIMessageAttachments.attach(boundary, composer, 1, URI, true) == 0, "exact limit");
        boundary.added = 1;
        check(WaveIMessageAttachments.attach(boundary, composer, 3, URI, true)
                == WaveIMessageAttachments.LIMIT_ERROR, "over cumulative iMessage budget");
        check(!WaveIMessageAttachments.checkAttachmentSize(0, MMS_LIMIT + 1), "scope is reset after failure");
        composer.iMessage = false;
        check(WaveIMessageAttachments.attach(new WorkingMessage(MMS_LIMIT - 1024, MMS_LIMIT),
                composer, 3, URI, true) == 0, "carrier-sized media still works");
        if (args.length != 0) streamFiles(args);
        System.out.println("attachment host tests passed (composer scopes, MMS limit, draft and retry intent"
                + (args.length == 0 ? "" : ", JPEG/MP4/MP3 upload and server refusal") + ")");
    }

    private static int attachAsync(ComposeMessageActivity composer, WorkingMessage draft, int type)
            throws Exception {
        FutureTask<Integer> attach = new FutureTask<>(() ->
                WaveIMessageAttachments.attach(draft, composer, type, URI, true));
        Runnable work = WaveIMessageAttachments.wrapAsyncAttachment(composer, draft, attach);
        composer.iMessage = false; // Disconnect after selection but before the worker runs.
        new Thread(work).start();
        return attach.get();
    }

    private static void streamFiles(String[] names) throws Exception {
        // Desktop Java's default verifier is only a fallback for its HTTPS implementation.
        // The throwaway trust store contains just our loopback peer's certificate.
        HttpsURLConnection.setDefaultHostnameVerifier((name, session) -> "localhost".equals(name));
        try (SSLServerSocket server = (SSLServerSocket) SSLServerSocketFactory.getDefault().createServerSocket(0)) {
            server.setSoTimeout(10_000);
            FutureTask<Void> receive = new FutureTask<>(() -> {
                try (SSLSocket conn = (SSLSocket) server.accept()) {
                    conn.setSoTimeout(10_000);
                    InputStream in = conn.getInputStream();
                    check(Frame.readFrom(in).role == Frame.ROLE_MEDIA, "media hello");
                    Frame.welcome(0).writeTo(conn.getOutputStream());
                    for (String name : names) {
                        Path path = Paths.get(name);
                        long size = Files.size(path);
                        MessageDigest sha = MessageDigest.getInstance("SHA-256");
                        long received = 0;
                        Frame put;
                        do {
                            put = Frame.readFrom(in);
                            check(put.type == Frame.TYPE_MEDIA_PUT && put.total == size && put.offset == received,
                                    "upload frame metadata");
                            sha.update(put.body);
                            received += put.body.length;
                        } while (received < size);
                        check(Arrays.equals(sha.digest(), MessageDigest.getInstance("SHA-256")
                                .digest(Files.readAllBytes(path))), "upload preserved " + path.getFileName());
                        Frame.mediaPutAck(put.mediaId, size).writeTo(conn.getOutputStream());
                    }
                    Frame refused = Frame.readFrom(in);
                    check(refused.type == Frame.TYPE_MEDIA_PUT, "expected refusal case");
                    Frame.mediaErr("unsupported media").writeTo(conn.getOutputStream());
                    check(Frame.readFrom(in).type == Frame.TYPE_BYE, "media close");
                }
                return null;
            });
            new Thread(receive).start();
            MediaClient client = new MediaClient("localhost", server.getLocalPort(), TOKEN).keepOpen();
            try {
                for (String name : names) {
                    Path path = Paths.get(name);
                    client.upload(() -> Files.newInputStream(path), Files.size(path), null);
                }
                try {
                    client.upload(() -> { throw new AssertionError("opened oversized source"); }, IMSG_LIMIT + 1, null);
                    throw new AssertionError("accepted oversized source");
                } catch (java.io.IOException expected) {
                    check(expected.getMessage().startsWith("Invalid upload size"), "limit error");
                }
                try {
                    client.upload(new byte[]{42}, null);
                    throw new AssertionError("accepted server refusal");
                } catch (MediaClient.ServerError expected) {
                    check("unsupported media".equals(expected.getMessage()), "server rejection preserved");
                }
                check(client.connectionsOpened() == 1, "all files used one media connection");
            } finally {
                client.close();
            }
            receive.get();
        }
    }

    private static void check(boolean value, String message) {
        if (!value) throw new AssertionError(message);
    }
}
