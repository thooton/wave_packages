#!/usr/bin/env python3
"""Compile WaveRcsBugleSeed.java and verify the Google Messages config JSON it builds."""
import json, pathlib, shutil, subprocess, tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "apps/BMms/java/com/android/mms/wave/WaveRcsBugleSeed.java"
EXPECTED_KEYS = """
iccids
mCapabilityDiscoveryConfiguration.disableInitialAddressBookScan
mCapabilityDiscoveryConfiguration.mCapInfoExpiry
mCapabilityDiscoveryConfiguration.mNonRcsCapInfoExpiry
mCapabilityDiscoveryConfiguration.mPollingPeriod
mCapabilityDiscoveryConfiguration.mPresenceDiscovery
mCapabilityDiscoveryConfiguration.msgCapValidity
mConfigState
mImsConfiguration.mAuthDigestPassword
mImsConfiguration.mAuthDigestRealm
mImsConfiguration.mAuthDigestUsername
mImsConfiguration.mAuthenticationScheme
mImsConfiguration.mDomain
mImsConfiguration.mIntUrlFmt
mImsConfiguration.mKeepAlive
mImsConfiguration.mLocalSipPort
mImsConfiguration.mNatUrlFmt
mImsConfiguration.mPcscfAddress
mImsConfiguration.mPcsfPort
mImsConfiguration.mPhoneContext
mImsConfiguration.mPrivateIdentity
mImsConfiguration.mPsMediaTransport
mImsConfiguration.mPsRtpTransport
mImsConfiguration.mPsSipTransport
mImsConfiguration.mPublicIdentity
mImsConfiguration.mQ
mImsConfiguration.mRegRetryBaseTime
mImsConfiguration.mRegRetryMaxTime
mImsConfiguration.mT1
mImsConfiguration.mT2
mImsConfiguration.mT4
mImsConfiguration.mUserName
mImsConfiguration.mWifiMediaTransport
mImsConfiguration.mWifiRtpTransport
mImsConfiguration.mWifiSipTransport
mImsConfiguration.rcsVolteSingleRegistration
mInstantMessageConfiguration.mAnonymousChat
mInstantMessageConfiguration.mAutoAccept
mInstantMessageConfiguration.mAutoAcceptGroupChat
mInstantMessageConfiguration.mChatAuth
mInstantMessageConfiguration.mChatRevokeTimer
mInstantMessageConfiguration.mConferenceFactoryUri
mInstantMessageConfiguration.mDefaultSharingMethod
mInstantMessageConfiguration.mDeferredMessageFunctionUri
mInstantMessageConfiguration.mDeliveryReportTimeout
mInstantMessageConfiguration.mExploderUri
mInstantMessageConfiguration.mFileTransferAutoAcceptSupported
mInstantMessageConfiguration.mFtCapAlwaysOn
mInstantMessageConfiguration.mFtDefaultMechanism
mInstantMessageConfiguration.mFtHttpCapAlwaysOn
mInstantMessageConfiguration.mFtHttpContentServerPassword
mInstantMessageConfiguration.mFtHttpContentServerUri
mInstantMessageConfiguration.mFtHttpContentServerUser
mInstantMessageConfiguration.mFtStoreAndForwardEnabled
mInstantMessageConfiguration.mFtThumbnailSupported
mInstantMessageConfiguration.mFullGroupSandFSupported
mInstantMessageConfiguration.mImCapAlwaysOn
mInstantMessageConfiguration.mImSessionStart
mInstantMessageConfiguration.mImWarnSF
mInstantMessageConfiguration.mMaxAdhocGroupSize
mInstantMessageConfiguration.mMaxConcurrentSession
mInstantMessageConfiguration.mMaxSize1to1
mInstantMessageConfiguration.mMaxSize1toM
mInstantMessageConfiguration.mMaxSizeFileTransfer
mInstantMessageConfiguration.mMessageTech
mInstantMessageConfiguration.mPublishPresenceCap
mInstantMessageConfiguration.mReconnectGuardTimer
mInstantMessageConfiguration.mSmsFallBackAuth
mInstantMessageConfiguration.mSwitchoverSize
mInstantMessageConfiguration.mTimerIdleSecs
mInstantMessageConfiguration.mWarnSizeFileTransfer
mLastUpdateSecs
mMediaConfiguration.localRtpPort
mMessageTech
mPresenceConfiguration.mUsePresence
mReconfigRequested
mSecondaryDeviceConfiguration.mIsChatEnabled
mSecondaryDeviceConfiguration.mIsFileTransferEnabled
mSecondaryDeviceConfiguration.mIsImageShareEnabled
mSecondaryDeviceConfiguration.mIsSendSmsEnabled
mSecondaryDeviceConfiguration.mIsVideoShareEnabled
mSecondaryDeviceConfiguration.mIsVoiceCallEnabled
mServicesConfiguration.mCallComposerAuth
mServicesConfiguration.mChatAuth
mServicesConfiguration.mFtAuth
mServicesConfiguration.mGeoLocPullAuth
mServicesConfiguration.mGeoLocPushAuth
mServicesConfiguration.mGroupChatAuth
mServicesConfiguration.mPostCallAuth
mServicesConfiguration.mPresenceProfile
mServicesConfiguration.mSharedMapAuth
mServicesConfiguration.mSharedSketchAuth
mServicesConfiguration.mStandaloneMsgAuth
mServicesConfiguration.mVideoShareAuth
mTachyonAuthToken
mToken.mExpirationTime
mToken.mValue
mType
mUserExperienceConfig.breakoutCallLabel
mUserExperienceConfig.ipCallLabel
mUserExperienceConfig.mAlwaysShowBreakoutCallButton
mUserExperienceConfig.mFileTransferFallbackDefault
mUserExperienceConfig.mFullyIntegratedMessagingSupported
mUserExperienceConfig.mMessageFallbackDefault
mUserExperienceConfig.mOneButtonVideoCall
mUserExperienceConfig.mUserAliasAuth
mValiditySecs
mVersion
mXdmsConfiguration.mAuthSecret
mXdmsConfiguration.mAuthUserName
mXdmsConfiguration.mRoot
rcsState
tachygramEnabled
tachyonUrl
""".split()

XML = """<?xml version="1.0"?>
<wap-provisioningdoc>
 <characteristic type="APPLICATION">
  <parm name="Private_User_Identity" value="+15550100001@ims.example.com"/>
  <parm name="Home_network_domain_name" value="ims.example.com"/>
  <parm name="Keep_Alive_Enabled" value="1"/>
  <parm name="Timer_T1" value="700"/>
  <parm name="RegRetryBaseTime" value="20"/>
  <characteristic type="Public_user_identity_List">
   <parm name="Public_user_Identity" value="sip:+15550100001"/>
   <parm name="Public_user_Identity" value="sip:+15550100001@ims.example.com"/>
  </characteristic>
  <characteristic type="PhoneContext_List">
   <parm name="PhoneContext" value="+1"/>
   <parm name="Public_user_identity" value="sip:+15550100001"/>
  </characteristic>
  <characteristic type="APPAUTH">
   <parm name="AuthType" value="digest"/>
   <parm name="Realm" value="ims.example.com"/>
   <parm name="UserName" value="+15550100001"/>
   <parm name="UserPwd" value="p&amp;ss"/>
  </characteristic>
  <characteristic type="Ext">
   <parm name="IntUrlFmt" value="0"/>
   <parm name="NatUrlFmt" value="0"/>
   <parm name="Q-Value" value="0.75"/>
   <characteristic type="SecondaryDevicePar">
    <parm name="Chat" value="1"/>
    <parm name="FileTransfer" value="0"/>
    <parm name="SendSms" value="1"/>
   </characteristic>
  </characteristic>
  <characteristic type="LBO_P-CSCF_Address"/>
  <characteristic type="ICSI_List"/>
  <characteristic type="SERVICES">
   <parm name="ChatAuth" value="1"/>
   <parm name="GroupChatAuth" value="1"/>
   <parm name="ftAuth" value="1"/>
   <parm name="standaloneMsgAuth" value="0"/>
   <parm name="geolocPushAuth" value="1"/>
   <parm name="geolocPullAuth" value="1"/>
   <parm name="composerAuth" value="0"/>
   <parm name="sharedMapAuth" value="0"/>
   <parm name="sharedSketchAuth" value="1"/>
   <parm name="postcallAuth" value="1"/>
   <parm name="presencePrfl" value="0"/>
   <parm name="vsAuth" value="0"/>
   <parm name="ChatMessagingTechnology" value="1"/>
  </characteristic>
  <characteristic type="PRESENCE">
   <parm name="usePresence" value="0"/>
   <parm name="presencePrfl" value="1"/>
  </characteristic>
  <characteristic type="XDMS">
   <parm name="XCAPRootURI" value="https://xcap.example.com"/>
   <parm name="XCAPAuthenticationUserName" value="user"/>
   <parm name="XCAPAuthenticationSecret" value="secret"/>
  </characteristic>
  <characteristic type="IM">
   <parm name="AutAccept" value="1"/>
   <parm name="AutAcceptGroupChat" value="1"/>
   <parm name="ChatRevokeTimer" value="300"/>
   <parm name="conf-fcty-uri" value="sip:conf@example.com"/>
   <parm name="deferred-msg-func-uri" value="sip:d@example.com"/>
   <parm name="exploder-uri" value="sip:e@example.com"/>
   <parm name="ftAutAccept" value="1"/>
   <parm name="ftCapAlwaysON" value="0"/>
   <parm name="ftDefaultMech" value="HTTP"/>
   <parm name="ftHTTPCSPwd" value="ftpwd"/>
   <parm name="ftHTTPCSURI" value="https://ft.example.com/upload?a=1&amp;b=2"/>
   <parm name="ftHTTPCSUser" value="+15550100001"/>
   <parm name="ftStAndFwEnabled" value="0"/>
   <parm name="ftThumb" value="1"/>
   <parm name="GroupChatFullStandFwd" value="1"/>
   <parm name="imCapAlwaysON" value="1"/>
   <parm name="imSessionStart" value="1"/>
   <parm name="imWarnSF" value="0"/>
   <parm name="max_adhoc_group_size" value="50"/>
   <parm name="MaxConcurrentSession" value="4"/>
   <parm name="MaxSize1to1" value="8192"/>
   <parm name="MaxSize1toM" value="8192"/>
   <parm name="MaxSizeFileTr" value="10485760"/>
   <parm name="SmsFallBackAuth" value="0"/>
   <parm name="TimerIdle" value="240"/>
   <parm name="ftWarnSize" value="2048"/>
   <parm name="imMsgTech" value="1"/>
  </characteristic>
  <characteristic type="CAPDISCOVERY">
   <parm name="disableInitialAddressBookScan" value="1"/>
   <parm name="capInfoExpiry" value="3600"/>
   <parm name="pollingPeriod" value="60"/>
   <parm name="presenceDisc" value="0"/>
   <characteristic type="Ext"><characteristic type="joyn"><parm name="msgCapValidity" value="30"/></characteristic></characteristic>
  </characteristic>
  <characteristic type="OTHER">
   <characteristic type="transportProto">
    <parm name="psMedia" value="enable"/>
    <parm name="psRTMedia" value="enable"/>
    <parm name="psSignalling" value="enable"/>
    <parm name="wifiMedia" value="enable"/>
    <parm name="wifiRTMedia" value="enable"/>
    <parm name="wifiSignalling" value="enable"/>
   </characteristic>
  </characteristic>
  <characteristic type="SERVICEPROVIDEREXT"><characteristic type="joyn"><characteristic type="Messaging">
   <parm name="deliveryTimeout" value="123"/>
   <parm name="ftHTTPCapAlwaysOn" value="1"/>
   <parm name="reconnectGuardTimer" value="99"/>
  </characteristic></characteristic></characteristic>
  <characteristic type="UX">
   <parm name="breakoutIPCallLabel" value="Breakout"/>
   <parm name="e2eIPCallLabel" value="Call"/>
   <parm name="oneButtonVideoCall" value="1"/>
   <parm name="userAliasAuth" value="1"/>
  </characteristic>
 </characteristic>
 <characteristic type="TOKEN"><parm name="token" value="acs-token-value"/><parm name="validity" value="2505600"/></characteristic>
 <characteristic type="VERS"><parm name="version" value="2"/><parm name="validity" value="419082"/></characteristic>
 <characteristic type="XGOOGLE"><parm name="ImUrl" value="instantmessaging-pa-jms-us.googleapis.com:443"/><parm name="kdsUrl" value="kds.example:443"/><characteristic type="ReducedFraming"><parm name="AuthToken" value="tachyon-auth-token"/></characteristic><characteristic type="Tachygram"><parm name="Enabled" value="1"/></characteristic></characteristic>
</wap-provisioningdoc>
"""

HARNESS = r'''
package com.android.mms.wave;
import java.nio.file.*;
public class SeedTest {
 public static void main(String[] a) throws Exception {
  String xml = new String(Files.readAllBytes(Paths.get(a[0])), "UTF-8");
  String out = WaveRcsBugleSeed.buildConfigJson(xml, "https://acs.example/", "fallback", "fallback-acs", 0, 100L, 1797000000L);
  Files.write(Paths.get(a[1]), out.getBytes("UTF-8"));
  String prefs = WaveRcsBugleSeed.buildPrefsXml(out, "https://acs.example/?a=1&b=2", "+15550100001", "session-1");
  Files.write(Paths.get(a[2]), prefs.getBytes("UTF-8"));
 }
}
'''

d = pathlib.Path(tempfile.mkdtemp(prefix="bugle-seed-test-"))
try:
    shutil.copy(SRC, d / "WaveRcsBugleSeed.java")
    (d / "SeedTest.java").write_text(HARNESS)
    (d / "fixture.xml").write_text(XML)
    subprocess.run(["javac", "-d", ".", "WaveRcsBugleSeed.java", "SeedTest.java"], cwd=d, check=True)
    subprocess.run(["java", "-cp", ".", "com.android.mms.wave.SeedTest", "fixture.xml", "out.json", "prefs.xml"], cwd=d, check=True)
    out = json.loads((d / "out.json").read_text())
    prefs_xml = (d / "prefs.xml").read_text()
finally:
    shutil.rmtree(d, ignore_errors=True)

import xml.etree.ElementTree as ET
prefs = {e.get("name"): (e.text if e.tag == "string" else e.get("value"))
         for e in ET.fromstring(prefs_xml)}
assert prefs["provisioning_engine_state_key"] == "ConfiguredState"
assert prefs["provisioning_engine_msisdn_key"] == "+15550100001"
assert prefs["provisioning_engine_acs_url"] == "https://acs.example/?a=1&b=2"
assert prefs["provisioning_engine_finished_provisioning_attempt_key"] == "true"
assert prefs["provisioning_engine_has_provisioned_once_key_v2"] == "true"
assert json.loads(prefs["provisioning_engine_rcs_configuration"]) == out

def flat(v, pre=""):
    result = {}
    for k, x in v.items():
        if isinstance(x, dict) and pre.count(".") < 1:
            result.update(flat(x, pre + k + "."))
        else:
            result[pre + k] = x
    return result

flat_out = flat(out)
assert sorted(flat_out) == sorted(EXPECTED_KEYS), (set(EXPECTED_KEYS) - set(flat_out), set(flat_out) - set(EXPECTED_KEYS))
assert out["mVersion"] == 2
assert out["mValiditySecs"] == 419082
assert out["mToken"]["mValue"] == "acs-token-value"
assert out["mToken"]["mExpirationTime"] == (1797000000 + 2505600) * 1000
assert out["mTachyonAuthToken"] == "tachyon-auth-token"
assert out["tachyonUrl"] == "instantmessaging-pa-jms-us.googleapis.com:443"
assert out["tachygramEnabled"] is True
assert out["mImsConfiguration"]["mPrivateIdentity"] == "+15550100001@ims.example.com"
assert out["mImsConfiguration"]["mDomain"] == "ims.example.com"
assert out["mImsConfiguration"]["mPublicIdentity"] == "sip:+15550100001"
assert out["mImsConfiguration"]["mPhoneContext"] == "sip:+15550100001"
assert out["mImsConfiguration"]["mAuthDigestPassword"] == "p&ss"
assert abs(out["mImsConfiguration"]["mQ"] - 0.75) < 0.001
assert out["mImsConfiguration"]["mT1"] == 700
assert out["mSecondaryDeviceConfiguration"]["mIsChatEnabled"] is True
assert out["mSecondaryDeviceConfiguration"]["mIsFileTransferEnabled"] is False
assert out["mInstantMessageConfiguration"]["mFtHttpContentServerUri"] == "https://ft.example.com/upload?a=1&b=2"
assert out["mInstantMessageConfiguration"]["mChatAuth"] is True
assert out["mServicesConfiguration"]["mChatAuth"] is True
assert out["mServicesConfiguration"]["mGeoLocPullAuth"] == 1
assert out["mPresenceConfiguration"]["mUsePresence"] is False
assert out["mInstantMessageConfiguration"]["mPublishPresenceCap"] is True
assert out["mInstantMessageConfiguration"]["mReconnectGuardTimer"] == 99
assert out["mInstantMessageConfiguration"]["mDeliveryReportTimeout"] == 123
assert out["mCapabilityDiscoveryConfiguration"]["msgCapValidity"] == 30
assert out["mUserExperienceConfig"]["mOneButtonVideoCall"] is True
assert out["mXdmsConfiguration"]["mRoot"] == "https://xcap.example.com"
print("rcs_bugle_seed_test: OK")
