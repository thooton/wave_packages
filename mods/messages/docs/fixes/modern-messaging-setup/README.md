# Modern messaging setup

Each service's mode picker stays in the settings hub. Bridge pairing is an
independent one-page action. Selecting bridge mode before pairing leaves the
service's setup row disabled and points to the bridge section. Pairing saves
credentials but neither changes the modes nor starts initial iMessage setup.

The iMessage setup action is shown until iMessage is configured. It authorizes
registration on the chosen route and uses real setup status for its progress checklist. Existing legacy registrations
with saved handles retain permission to renew. With two different routes active,
provider status is taken only from the configured route for each service.

Failed iMessage and RCS setup screens offer `View full logs` with a bounded,
scrollable trail of steps, connection events, full exceptions and cleanup status.
RCS setup seeds `Settings.Global.multi_cb=0` and sets the setup-scoped
`persist.gmscompat.rcs_setup_active` property before launching the temporary RCS
helper. Sandboxed GMS modules write `Settings.Secure`/`Settings.Global` during check-in and
module initialization; without the gate the uncaught `SecurityException` kills the GMS
process and Phenotype and RCS registration never start. The patched stock
`SettingsProvider` drops those writes as no-ops while the property is set, so GMS gets no
permission and no setting changes. While the same property is set, `GmsCompatShim` also
presents a synthetic Google-signed `com.android.vending` package to setup callers so Bugle's
`GooglePlayServicesUtil` does not fail with `SERVICE_INVALID` on a clean phone without Play
Store. The property is reset on cleanup and on every boot.

RCS setup uses the version-matched Google stack pinned on the `rcs-bootstrap` release.
It stops without changing an existing Google Play Services, Services Framework, or Google
Messages installation. Cleanup uninstalls only the packages installed by the current attempt.
GMS `23.25.18`, GSF `8.0.0`, and the `20230529` RCS helper. Any locally staged bootstrap APKs
are checked against the pinned SHA-256 before use; stale cached GMS builds are ignored and
replaced from the verified source. During setup the module also disables GMS location/MDM
components, grants setup-scoped app-ops for GMS phone/SMS access, fixes Bugle `shared_prefs`
ownership/SELinux context and mode before triggering the SetupWizard and
`ACTION_RCS_PROVISIONING` receivers, and clears stale WorkManager backoff and provisioning state.
The stock `TeleService` overlay appends the Luhn check digit to Sonim's 14-digit IMEI only for
sandboxed setup packages, so Check-In and ACS requests receive the GSMA-valid 15-digit IMEI.
If the carrier/Google bootstrap returns a version 0 config that still carries a rotating ACS
token, the setup accepts it and renews a valid configuration over HTTPS before restoring
Messages. When Bugle stores an active config, its `shared_prefs` directory is created with the
Bugle app's owner, mode and SELinux label so Phenotype is not blocked by unreadable prefs.

Setup reads the carrier's RCS settings (`com.google.android.ims.library` Phenotype flags:
ACS server, RCS enabled, `RcsProvisioning__enable_upi`, OTP pattern/length) straight from the
temporary GMS `phenotype.db` and waits up to 90s for them before Bugle evaluates availability, so
Bugle never caches `DISABLED_VIA_GSERVICES` from a start that raced the flag download. Carriers
where Google verifies the number (UPI on, e.g. AT&T) keep the Bugle path. Carriers that verify
with their own SMS code (UPI off, e.g. T-Mobile US) are provisioned per GSMA RCC.14 by the module
itself: an HTTPS SIM request to the carrier's ACS (an `http://` flag URL is upgraded to HTTPS),
which answers with an empty 200 or 511 and a session cookie and texts a code; the module catches
the plain-text SMS (`SMS_port=0`; port-addressed SMS is not delivered on the XP3800), confirms it
with `OTP=` and the cookie, and stores the returned config. Bugle 20230529 mistakes that empty
200 for a disabled version 0 config and never sends the code, which is why T-Mobile setup failed
before. The same flow is the fallback when the Bugle path produces no config. Google Messages is
stopped and kept from receiving texts while the code is pending, and the verification texts the
run received are deleted afterwards.

Installing the module turns on Magisk's Zygisk and DenyList (Magisk 24+; effective after the
install reboot, never re-applied at boot), because the DenyList entries setup adds for the
temporary Google apps only hide root with Zygisk on; Google's number verification can fail when
it sees root. The setup log records the Zygisk/DenyList state at the start of each run.

Google's phone-number verification answers "no challenge" (state 1, with a retry-after) when it
will not verify a line right now, typically after several attempts in a short time. Setup detects
that in seconds and reports it instead of waiting out Google Messages' 5-minute timeout, and it
lets Google Messages start provisioning once (when the carrier settings arrive) instead of
restarting it, so a single run asks Google to verify the number only once.

Carrier behaviour is tested end to end on a test phone with `tools/testing/rcs_mock_e2e.sh <serial>`.
Build and package with `WAVE_RCS_MOCK_BUILD=1`, then install and reboot the resulting `-mock.zip`.
The mock ACS (via `adb reverse`) exercises empty 200, 511, custom-format codes, phone-number-required,
network-authenticated, disabled, wrong-code, missing-text, rate-limited and failed-renewal responses.
The rate-limit case verifies that setup does not send a second request with the phone number. It can also
simulate the Google helper handing back an active config, a config that needs renewal before use,
or no usable config. Those cases exercise the import and renewal paths, not live Google attestation.
Setup keeps provisional credentials separate until it has a usable transport token. Mock mode uses
separate credentials and does not install Google apps or use a bridge. Release builds ignore the
mock properties and use HTTPS only. `rcs_otp_test.py` tests code extraction on the host.
Every setup screen keeps the display bright and awake until it closes. The
settings and notification summary show the bridge's current keepalive for
services using it, and the adaptive APNs interval for Direct iMessage when
known. The Direct RCS sleep poll is not a keepalive.

To check on a keypad, select Via bridge server while unpaired in either mode
picker. Verify the picker closes without opening setup, then scroll to Bridge
server, open the pairing form, try an invalid code, and check that Cancel and
Back return to the same list. Pair against a test server before testing the
separate iMessage and RCS setup actions. Both ready screens should have only a
Done button; RCS also displays the registered number when available.
