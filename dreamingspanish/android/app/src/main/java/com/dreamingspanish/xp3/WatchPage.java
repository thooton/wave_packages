package com.dreamingspanish.xp3;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.webkit.WebChromeClient;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.WebBackForwardList;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import com.xp3.common.Json;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** The service's unmodified watch page, including its own email sign-in and player. */
final class WatchPage extends WebView {
    private static final String ORIGIN = "https://app.dreaming.com";
    private static final String START = ORIGIN + "/__wave_session_bootstrap";
    // This local document makes no network requests and has no remote scripts.
    private static final String DOCUMENT = "<!doctype html><meta charset=utf-8>"
        + "<meta http-equiv='Content-Security-Policy' content=\"default-src 'none'; base-uri 'none'\">";
    private static final Pattern CHROME = Pattern.compile("\\bChrome/([0-9]+)\\.");
    private String guest;
    private boolean disposed;
    private boolean initialPage = true;

    interface Listener {
        void ready();
        void failed(String reason);
    }

    static boolean supported(Context context) {
        // The current site uses modern JS, including optional chaining and Array.at.
        // A stock Android 8.1 WebView may be much too old even if it is installed.
        Matcher version = CHROME.matcher(WebSettings.getDefaultUserAgent(context));
        return version.find() && Integer.parseInt(version.group(1)) >= 92;
    }

    @SuppressLint("SetJavaScriptEnabled") // Only Dreaming's HTTPS page, with no native bridge.
    WatchPage(Context context) {
        super(context);
        WebView.setWebContentsDebuggingEnabled(false);
        WebSettings settings = getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(false);
        settings.setAllowContentAccess(false);
        settings.setAllowFileAccessFromFileURLs(false);
        settings.setAllowUniversalAccessFromFileURLs(false);
        settings.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        settings.setMediaPlaybackRequiresUserGesture(true);
        settings.setSupportMultipleWindows(false);
        setFocusable(true);
        setFocusableInTouchMode(true);
    }

    void open(String watchUrl, String token, Listener listener) {
        guest = token;
        setWebViewClient(new WebViewClient() {
            @Override public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                // Do not hand off external links, custom schemes, or login redirects to random apps.
                return request.isForMainFrame() && !official(request.getUrl());
            }

            @Override public void onPageStarted(WebView view, String url, Bitmap icon) {
                if (disposed || official(Uri.parse(url))) return;
                view.stopLoading();
                listener.failed("Dreaming tried to leave its watch site. Try email sign-in or use a browser.");
            }

            @Override public void onPageFinished(WebView view, String url) {
                if (disposed) return;
                if (START.equals(url) && guest != null) {
                    // Share only the app's existing guest assignment. Never read the web token,
                    // overwrite a web sign-in, or put a credential in a URL, Intent or bridge.
                    String script = "(function(){try{if(location.href!==" + Json.write(START)
                        + ")return false;if(!localStorage.getItem('token'))localStorage.setItem('token',"
                        + Json.write(guest) + ");return true;}catch(e){return false;}})()";
                    guest = null;
                    evaluateJavascript(script, result -> {
                        if (disposed) return;
                        if ("true".equals(result)) loadUrl(watchUrl);
                        else listener.failed("Couldn't start the official Dreaming session.");
                    });
                } else if (initialPage && !START.equals(url) && official(Uri.parse(url))) {
                    initialPage = false;
                    clearHistory();
                    listener.ready();
                }
            }

            @Override public void onReceivedError(WebView view, WebResourceRequest request, WebResourceError error) {
                if (!disposed && request.isForMainFrame()) listener.failed("Couldn't load the Dreaming watch page.");
            }

            @Override public void onReceivedHttpError(WebView view, WebResourceRequest request, WebResourceResponse error) {
                if (!disposed && request.isForMainFrame()) listener.failed("The Dreaming watch page is unavailable.");
            }

            @Override public boolean onRenderProcessGone(WebView view, RenderProcessGoneDetail detail) {
                if (!disposed) listener.failed("The built-in web viewer stopped.");
                return true;
            }
        });
        loadDataWithBaseURL(START, DOCUMENT, "text/html", "UTF-8", START);
    }

    private static boolean official(Uri uri) {
        return "https".equals(uri.getScheme()) && "app.dreaming.com".equals(uri.getEncodedAuthority());
    }

    void pausePage() {
        onPause();
        evaluateJavascript("document.querySelectorAll('video,audio').forEach(function(m){m.pause()})", null);
    }

    boolean goBackWithinPage() {
        if (initialPage || !canGoBack()) return false;
        // Never revisit the local bootstrap document.
        WebBackForwardList history = copyBackForwardList();
        if (history.getCurrentIndex() <= 0
            || START.equals(history.getItemAtIndex(history.getCurrentIndex() - 1).getUrl())) return false;
        goBack();
        return true;
    }

    void dispose() {
        disposed = true;
        guest = null;
        destroy();
    }
}
