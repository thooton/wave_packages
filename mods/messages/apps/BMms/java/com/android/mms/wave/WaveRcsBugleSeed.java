package com.android.mms.wave;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Builds Google Messages' provisioning_engine_rcs_configuration JSON from a carrier's ACS XML.
 * The carrier-OTP path obtains a valid config without Google's UPI flow, so the temporary Google
 * helper needs this active configuration before its startup Tachyon registration will run.
 * Pure Java (no Android classes) so tools/testing/rcs_bugle_seed_test.py can validate it on host.
 */
final class WaveRcsBugleSeed {
    private static final Pattern TAG = Pattern.compile("<\\s*(/?)\\s*([A-Za-z0-9_:.-]+)([^>]*)>", Pattern.DOTALL);
    private static final Pattern ATTR = Pattern.compile("([A-Za-z0-9_:.-]+)\\s*=\\s*\"([^\"]*)\"");

    private static final class Source {
        final Map<String, List<String>> values = new LinkedHashMap<String, List<String>>();

        void add(String path, String name, String value) {
            String key = path.toLowerCase(Locale.ROOT) + "|" + name.toLowerCase(Locale.ROOT);
            List<String> list = values.get(key);
            if (list == null) {
                list = new ArrayList<String>();
                values.put(key, list);
            }
            list.add(value);
        }

        List<String> all(String path, String name) {
            List<String> list = values.get(path.toLowerCase(Locale.ROOT) + "|" + name.toLowerCase(Locale.ROOT));
            return list == null ? new ArrayList<String>() : list;
        }

        String str(String path, String name, String fallback) {
            for (String v : all(path, name)) if (v != null && !v.isEmpty()) return v;
            return fallback;
        }

        int integer(String path, String name, int fallback) {
            String v = str(path, name, "");
            try { return Integer.parseInt(v.trim()); } catch (Throwable ignored) { return fallback; }
        }

        long integer64(String path, String name, long fallback) {
            String v = str(path, name, "");
            try { return Long.parseLong(v.trim()); } catch (Throwable ignored) { return fallback; }
        }

        float decimal(String path, String name, float fallback) {
            String v = str(path, name, "");
            try { return Float.parseFloat(v.trim()); } catch (Throwable ignored) { return fallback; }
        }

        boolean bool(String path, String name, boolean fallback) {
            for (String v : all(path, name)) {
                String s = v.trim().toLowerCase(Locale.ROOT);
                if (s.equals("1") || s.equals("true") || s.equals("yes") || s.equals("on")) return true;
                if (s.equals("0") || s.equals("false") || s.equals("no") || s.equals("off")) return false;
            }
            return fallback;
        }
    }

    private WaveRcsBugleSeed() {}

    static String buildConfigJson(String xml, String acsUrl, String fallbackAuthToken,
                                  String fallbackAcsToken, int fallbackVersion,
                                  long fallbackValiditySecs, long nowSecs) {
        Source s = parseXml(xml);
        String app = "application";
        String imPath = "application/im";
        String ux = "application/ux";
        String joynMsg = "application/serviceproviderext/joyn/messaging";

        String authToken = s.str("xgoogle/reducedframing", "authtoken", fallbackAuthToken);
        String acsToken = s.str("token", "token", fallbackAcsToken);
        int version = s.integer("vers", "version", fallbackVersion);
        long validity = s.integer64("vers", "validity", fallbackValiditySecs);
        if (validity <= 0) validity = 345600L;
        long tokenValidity = s.integer64("token", "validity", validity);
        if (tokenValidity <= 0) tokenValidity = validity;

        String publicIdentity = firstOr(s.all("application/public_user_identity_list", "public_user_identity"),
                s.str(app, "public_user_identity", ""));
        String phoneContext = s.str("application/phonecontext_list", "public_user_identity",
                s.str("application/phonecontext_list", "phonecontext", ""));
        String domain = s.str(app, "home_network_domain_name", "");
        String user = s.str("application/appauth", "username", s.str(imPath, "fthttpcsuser", ""));

        Map<String, Object> root = map();

        root.put("iccids", "");
        Map<String, Object> cap = map();
        cap.put("disableInitialAddressBookScan", s.bool("application/capdiscovery", "disableinitialaddressbookscan", true));
        cap.put("mCapInfoExpiry", s.integer("application/capdiscovery", "capinfoexpiry", 0));
        cap.put("mNonRcsCapInfoExpiry", 0);
        cap.put("mPollingPeriod", s.integer("application/capdiscovery", "pollingperiod", 0));
        cap.put("mPresenceDiscovery", s.bool("application/capdiscovery", "presencedisc", false));
        cap.put("msgCapValidity", s.integer("application/capdiscovery/ext/joyn", "msgcapvalidity", 10));
        root.put("mCapabilityDiscoveryConfiguration", cap);

        root.put("mChatbotConfiguration", map());
        root.put("mConfigState", 1);
        root.put("mConfirmationConfiguration", map());

        Map<String, Object> ims = map();
        ims.put("mAuthDigestPassword", s.str("application/appauth", "userpwd", ""));
        ims.put("mAuthDigestRealm", s.str("application/appauth", "realm", domain));
        ims.put("mAuthDigestUsername", s.str("application/appauth", "username", user));
        ims.put("mAuthenticationScheme", s.str("application/appauth", "authtype", ""));
        ims.put("mDomain", domain);
        ims.put("mIntUrlFmt", s.str("application/ext", "inturlfmt", ""));
        ims.put("mKeepAlive", s.bool(app, "keep_alive_enabled", true));
        ims.put("mLocalSipPort", 5762);
        ims.put("mNatUrlFmt", s.str("application/ext", "naturlfmt", ""));
        ims.put("mPcscfAddress", s.str("application/lbo_p-cscf_address", "address", ""));
        ims.put("mPcsfPort", -1);
        ims.put("mPhoneContext", phoneContext);
        ims.put("mPrivateIdentity", s.str(app, "private_user_identity", ""));
        ims.put("mPsMediaTransport", s.str("application/other/transportproto", "psmedia", ""));
        ims.put("mPsRtpTransport", s.str("application/other/transportproto", "psrtmedia", ""));
        ims.put("mPsSipTransport", s.str("application/other/transportproto", "pssignalling", ""));
        ims.put("mPublicIdentity", publicIdentity);
        ims.put("mQ", s.decimal("application/ext", "q-value", 0.5f));
        ims.put("mRegRetryBaseTime", s.integer(app, "regretrybasetime", 30));
        ims.put("mRegRetryMaxTime", s.integer(app, "regretrymaxtime", 1800));
        ims.put("mT1", s.integer(app, "timer_t1", 600));
        ims.put("mT2", s.integer(app, "timer_t2", 9500));
        ims.put("mT4", s.integer(app, "timer_t4", 10000));
        ims.put("mUserName", user);
        ims.put("mWifiMediaTransport", s.str("application/other/transportproto", "wifimedia", ""));
        ims.put("mWifiRtpTransport", s.str("application/other/transportproto", "wifirtmedia", ""));
        ims.put("mWifiSipTransport", s.str("application/other/transportproto", "wifisignalling", ""));
        ims.put("rcsVolteSingleRegistration", false);
        root.put("mImsConfiguration", ims);

        Map<String, Object> im = map();
        im.put("mAnonymousChat", true);
        im.put("mAutoAccept", s.bool(imPath, "autaccept", true));
        im.put("mAutoAcceptGroupChat", s.bool(imPath, "autacceptgroupchat", true));
        im.put("mChatAuth", s.bool("application/services", "chatauth", false));
        im.put("mChatRevokeTimer", s.integer(imPath, "chatrevoketimer", 420));
        im.put("mConferenceFactoryUri", s.str(imPath, "conf-fcty-uri", ""));
        im.put("mDefaultSharingMethod", -1);
        im.put("mDeferredMessageFunctionUri", s.str(imPath, "deferred-msg-func-uri", ""));
        im.put("mDeliveryReportTimeout", s.integer(joynMsg, "deliverytimeout", 300));
        im.put("mExploderUri", s.str(imPath, "exploder-uri", ""));
        im.put("mFileTransferAutoAcceptSupported", s.bool(imPath, "ftautaccept", true));
        im.put("mFtCapAlwaysOn", s.bool(imPath, "ftcapalwayson", false));
        im.put("mFtDefaultMechanism", s.str(imPath, "ftdefaultmech", ""));
        im.put("mFtHttpCapAlwaysOn", s.bool(joynMsg, "fthttpcapalwayson", true));
        im.put("mFtHttpContentServerPassword", s.str(imPath, "fthttpcspwd", ""));
        im.put("mFtHttpContentServerUri", s.str(imPath, "fthttpcsuri", ""));
        im.put("mFtHttpContentServerUser", s.str(imPath, "fthttpcsuser", user));
        im.put("mFtStoreAndForwardEnabled", s.bool(imPath, "ftstandfwenabled", false));
        im.put("mFtThumbnailSupported", s.bool(imPath, "ftthumb", false));
        im.put("mFullGroupSandFSupported", s.bool(imPath, "groupchatfullstandfwd", true));
        im.put("mImCapAlwaysOn", s.bool(imPath, "imcapalwayson", true));
        im.put("mImSessionStart", s.integer(imPath, "imsessionstart", 0));
        im.put("mImWarnSF", s.bool(imPath, "imwarnsf", false));
        im.put("mMaxAdhocGroupSize", s.integer(imPath, "max_adhoc_group_size", 100));
        im.put("mMaxConcurrentSession", s.integer(imPath, "maxconcurrentsession", 0));
        im.put("mMaxSize1to1", s.integer(imPath, "maxsize1to1", 8192));
        im.put("mMaxSize1toM", s.integer(imPath, "maxsize1tom", 8192));
        im.put("mMaxSizeFileTransfer", s.integer(imPath, "maxsizefiletr", 104857600));
        im.put("mMessageTech", s.integer("application/services", "chatmessagingtechnology", 1));
        im.put("mPublishPresenceCap", s.bool("application/presence", "presenceprfl", false));
        im.put("mReconnectGuardTimer", s.integer(joynMsg, "reconnectguardtimer", 120));
        im.put("mSmsFallBackAuth", s.bool(imPath, "smsfallbackauth", false));
        im.put("mSwitchoverSize", 1300);
        im.put("mTimerIdleSecs", s.integer(imPath, "timeridle", 180));
        im.put("mWarnSizeFileTransfer", s.integer(imPath, "ftwarnsize", 104857600));
        root.put("mInstantMessageConfiguration", im);

        root.put("mLastUpdateSecs", nowSecs);
        Map<String, Object> media = map();
        media.put("localRtpPort", 7500);
        root.put("mMediaConfiguration", media);
        root.put("mMessageTech", 0);
        Map<String, Object> pres = map();
        pres.put("mUsePresence", s.bool("application/presence", "usepresence", false));
        root.put("mPresenceConfiguration", pres);
        root.put("mReconfigRequested", false);

        Map<String, Object> sec = map();
        String secPath = "application/ext/secondarydevicepar";
        sec.put("mIsChatEnabled", s.bool(secPath, "chat", true));
        sec.put("mIsFileTransferEnabled", s.bool(secPath, "filetransfer", true));
        sec.put("mIsImageShareEnabled", s.bool(secPath, "imageshare", true));
        sec.put("mIsSendSmsEnabled", s.bool(secPath, "sendsms", true));
        sec.put("mIsVideoShareEnabled", s.bool(secPath, "videoshare", true));
        sec.put("mIsVoiceCallEnabled", s.bool(secPath, "voicecall", true));
        root.put("mSecondaryDeviceConfiguration", sec);

        Map<String, Object> svc = map();
        String svcPath = "application/services";
        svc.put("mCallComposerAuth", s.bool(svcPath, "composerauth", false));
        svc.put("mChatAuth", s.bool(svcPath, "chatauth", true));
        svc.put("mFtAuth", s.bool(svcPath, "ftauth", true));
        svc.put("mGeoLocPullAuth", s.integer(svcPath, "geolocpullauth", 0));
        svc.put("mGeoLocPushAuth", s.bool(svcPath, "geolocpushauth", true));
        svc.put("mGroupChatAuth", s.bool(svcPath, "groupchatauth", true));
        svc.put("mPostCallAuth", s.bool(svcPath, "postcallauth", false));
        svc.put("mPresenceProfile", s.bool(svcPath, "presenceprfl", false));
        svc.put("mSharedMapAuth", s.bool(svcPath, "sharedmapauth", false));
        svc.put("mSharedSketchAuth", s.bool(svcPath, "sharedsketchauth", false));
        svc.put("mStandaloneMsgAuth", s.bool(svcPath, "standalonemsgauth", false));
        svc.put("mVideoShareAuth", s.integer(svcPath, "vsauth", 0));
        root.put("mServicesConfiguration", svc);

        root.put("mTachyonAuthToken", authToken);
        Map<String, Object> token = map();
        token.put("mExpirationTime", (nowSecs + tokenValidity) * 1000L);
        token.put("mValue", acsToken);
        root.put("mToken", token);
        root.put("mType", 1);

        Map<String, Object> uxMap = map();
        uxMap.put("breakoutCallLabel", s.str(ux, "breakoutipcalllabel", ""));
        uxMap.put("ipCallLabel", s.str(ux, "e2eipcalllabel", ""));
        uxMap.put("mAlwaysShowBreakoutCallButton", false);
        uxMap.put("mFileTransferFallbackDefault", 0);
        uxMap.put("mFullyIntegratedMessagingSupported", true);
        uxMap.put("mMessageFallbackDefault", 0);
        uxMap.put("mOneButtonVideoCall", s.bool(ux, "onebuttonvideocall", false));
        uxMap.put("mUserAliasAuth", s.bool(ux, "useraliasauth", false));
        root.put("mUserExperienceConfig", uxMap);
        root.put("mValiditySecs", validity);
        root.put("mVersion", version);

        Map<String, Object> xdms = map();
        xdms.put("mAuthSecret", s.str("application/xdms", "xcapauthenticationsecret", ""));
        xdms.put("mAuthUserName", s.str("application/xdms", "xcapauthenticationusername", ""));
        xdms.put("mRoot", s.str("application/xdms", "xcaprooturi", ""));
        root.put("mXdmsConfiguration", xdms);

        root.put("rcsState", 0);
        root.put("tachygramEnabled", s.bool("xgoogle/tachygram", "enabled", true));
        root.put("tachyonUrl", s.str("xgoogle", "imurl", "instantmessaging-pa-jms-us.googleapis.com:443"));
        return toJson(root);
    }

    private static String firstOr(List<String> values, String fallback) {
        for (String v : values) if (v != null && !v.isEmpty()) return v;
        return fallback;
    }

    private static Source parseXml(String xml) {
        Source out = new Source();
        Deque<String> stack = new ArrayDeque<String>();
        Matcher m = TAG.matcher(xml == null ? "" : xml);
        while (m.find()) {
            String slash = m.group(1);
            String name = m.group(2).toLowerCase(Locale.ROOT);
            String rest = m.group(3) == null ? "" : m.group(3);
            boolean selfClosing = rest.trim().endsWith("/");
            if (slash.equals("/")) {
                if (name.equals("characteristic") && !stack.isEmpty()) stack.removeLast();
                continue;
            }
            if (name.equals("characteristic")) {
                Map<String, String> attrs = attrs(rest);
                String type = attrs.get("type");
                if (!selfClosing) stack.addLast(type == null ? "" : type);
            } else if (name.equals("parm")) {
                Map<String, String> attrs = attrs(rest);
                String pname = attrs.get("name");
                if (pname != null) {
                    String path = join(stack);
                    out.add(path, pname, attrs.get("value") == null ? "" : attrs.get("value"));
                }
            }
        }
        return out;
    }

    private static String join(Deque<String> stack) {
        StringBuilder sb = new StringBuilder();
        for (String part : stack) {
            if (sb.length() > 0) sb.append('/');
            sb.append(part);
        }
        return sb.toString();
    }

    private static Map<String, String> attrs(String raw) {
        Map<String, String> out = new LinkedHashMap<String, String>();
        Matcher m = ATTR.matcher(raw);
        while (m.find()) {
            out.put(m.group(1).toLowerCase(Locale.ROOT), xmlUnescape(m.group(2)));
        }
        return out;
    }

    private static String xmlUnescape(String s) {
        if (s == null || s.indexOf('&') < 0) return s == null ? "" : s;
        return s.replace("&quot;", "\"").replace("&apos;", "'")
                .replace("&lt;", "<").replace("&gt;", ">").replace("&amp;", "&");
    }

    /** Android SharedPreferences XML for the provisioning engine cache seed file. */
    static String buildPrefsXml(String seedJson, String acsUrl, String msisdn, String session) {
        return "<?xml version='1.0' encoding='utf-8' standalone='yes' ?>\n"
                + "<map>\n"
                + "    <int name=\"provisioning_engine_replay_count_key\" value=\"0\" />\n"
                + "    <string name=\"provisioning_engine_provisioning_session_id_key\">"
                + xmlEsc(session) + "</string>\n"
                + "    <string name=\"provisioning_engine_msisdn_key\">"
                + xmlEsc(msisdn) + "</string>\n"
                + "    <long name=\"provisioning_engine_next_retry_time_key\" value=\"0\" />\n"
                + "    <boolean name=\"provisioning_engine_finished_provisioning_attempt_key\" value=\"true\" />\n"
                + "    <boolean name=\"provisioning_engine_has_provisioned_once_key_v2\" value=\"true\" />\n"
                + "    <string name=\"provisioning_engine_rcs_configuration\">"
                + xmlEsc(seedJson) + "</string>\n"
                + "    <string name=\"provisioning_engine_state_key\">ConfiguredState</string>\n"
                + "    <int name=\"provisioning_engine_retry_count_key\" value=\"0\" />\n"
                + "    <string name=\"provisioning_engine_acs_url\">" + xmlEsc(acsUrl) + "</string>\n"
                + "</map>\n";
    }

    private static String xmlEsc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&apos;");
    }

    private static Map<String, Object> map() {
        return new LinkedHashMap<String, Object>();
    }

    private static String toJson(Object value) {
        StringBuilder sb = new StringBuilder();
        writeJson(sb, value);
        return sb.toString();
    }

    private static void writeJson(StringBuilder sb, Object value) {
        if (value == null) {
            sb.append("null");
        } else if (value instanceof String) {
            writeString(sb, (String) value);
        } else if (value instanceof Boolean || value instanceof Number) {
            sb.append(value.toString());
        } else if (value instanceof Map) {
            sb.append('{');
            boolean first = true;
            for (Map.Entry<?, ?> e : ((Map<?, ?>) value).entrySet()) {
                if (!first) sb.append(',');
                first = false;
                writeString(sb, String.valueOf(e.getKey()));
                sb.append(':');
                writeJson(sb, e.getValue());
            }
            sb.append('}');
        } else if (value instanceof List) {
            sb.append('[');
            boolean first = true;
            for (Object item : (List<?>) value) {
                if (!first) sb.append(',');
                first = false;
                writeJson(sb, item);
            }
            sb.append(']');
        } else {
            writeString(sb, String.valueOf(value));
        }
    }

    private static void writeString(StringBuilder sb, String value) {
        sb.append('"');
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            switch (c) {
                case '"': sb.append("\\\""); break;
                case '\\': sb.append("\\\\"); break;
                case '\n': sb.append("\\n"); break;
                case '\r': sb.append("\\r"); break;
                case '\t': sb.append("\\t"); break;
                default:
                    if (c < 0x20) {
                        sb.append(String.format(Locale.ROOT, "\\u%04x", (int) c));
                    } else {
                        sb.append(c);
                    }
            }
        }
        sb.append('"');
    }
}
