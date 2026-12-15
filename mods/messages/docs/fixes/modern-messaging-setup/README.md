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
