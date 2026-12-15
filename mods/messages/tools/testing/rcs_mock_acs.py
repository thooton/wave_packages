#!/usr/bin/env python3
"""Mock carrier RCS auto-configuration server (GSMA RCC.07/RCC.14) for end-to-end tests of the
module's carrier provisioning on a real phone.

    adb reverse tcp:8099 tcp:8099
    python3 rcs_mock_acs.py --serial <device> [--port 8099]
    adb shell su -c setprop persist.wave.rcs_mock_acs http://127.0.0.1:8099/
    curl 'http://127.0.0.1:8099/_scenario?name=otp_empty200'

Scenarios (how real carriers answer a first request from a client they cannot identify):
  otp_empty200     200 with an empty body + session cookie, OTP texted "G-123456" (T-Mobile US / Jibe)
  otp_511          511 + cookie, OTP texted in plain words (RCC.14 reference flow)
  otp_custom       200 empty, OTP in a carrier-specific format matched by a carrier pattern
  otp_needs_msisdn disabled config until the request carries msisdn=, then the OTP flow
  network_auth     full config on the first request (network-authenticated carriers)
  disabled         version 0 config with no token (carrier does not offer RCS this way, e.g. AT&T)
  wrong_otp        OTP flow, but the code is rejected
  no_sms           OTP flow, but the text never arrives
  renewal_fail     provisioning works, token renewal returns a disabled config
  rate_limited     HTTP 429 on the first request, no retry with additional identifiers
  google_active    import a simulated verified helper config, then renew its rotating token
  google_token_only import a version-zero helper config with only the rotating token, then renew
  google_inactive  reject a helper config with neither an active version nor a rotating token
The OTP text is inserted into the phone's SMS inbox through adb (root) a moment after the
request, the way a delivered text would appear. Every request is logged to stdout.
"""
import argparse
import http.server
import random
import subprocess
import threading
import time
import urllib.parse

STATE = {'scenario': 'otp_empty200', 'otp': None, 'cookie': None, 'requests': [], 'token': None}
LOCK = threading.Lock()
ARGS = None


def config_xml(version, token):
    tok = '' if not token else f'''
  <characteristic type="TOKEN">
    <parm name="token" value="{token}"/>
    <parm name="validity" value="2505600"/>
  </characteristic>'''
    app = '' if version <= 0 else '''
  <characteristic type="APPLICATION">
    <characteristic type="SERVICES"><parm name="ChatAuth" value="1"/></characteristic>
    <characteristic type="IM">
      <parm name="ftHTTPCSURI" value="https://ft.mock.example/upload"/>
      <parm name="ftHTTPCSUser" value="+16027180316"/>
    </characteristic>
    <characteristic type="XGOOGLE">
      <parm name="ImUrl" value="instantmessaging-pa.mock.example:443"/>
      <parm name="KdsUrl" value="kds.mock.example:443"/>
      <characteristic type="ReducedFraming"><parm name="AuthToken" value="MOCK_AUTH_''' + str(version) + '''"/></characteristic>
    </characteristic>
  </characteristic>'''
    return f'''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<wap-provisioningdoc version="1.1">{tok}
  <characteristic type="VERS">
    <parm name="version" value="{version}"/>
    <parm name="validity" value="{86400 if version > 0 else 0}"/>
  </characteristic>{app}
</wap-provisioningdoc>
'''


def send_sms(body, delay):
    def go():
        time.sleep(delay)
        ms = int(time.time() * 1000)
        quoted = body.replace("'", "")
        cmd = (f"cmd appops set com.android.shell WRITE_SMS allow; "
               f"content insert --uri content://sms/inbox --bind address:s:WaveRcsMock "
               f"--bind body:s:'{quoted}' --bind date:l:{ms} --bind read:i:0; cmd appops set com.android.shell WRITE_SMS default")
        subprocess.run(['adb', '-s', ARGS.serial, 'shell', cmd], capture_output=True, timeout=30)
        print(f'  -> texted: {body}', flush=True)
    threading.Thread(target=go, daemon=True).start()


class H(http.server.BaseHTTPRequestHandler):
    def log_message(self, *a):
        pass

    def reply(self, code, body='', cookie=None):
        data = body.encode()
        self.send_response(code)
        if body:
            self.send_header('Content-Type', 'text/xml; charset=utf-8')
        if cookie:
            self.send_header('Set-Cookie', f'JIBE_ACS_COOKIE={cookie}; Path=/; Secure; HttpOnly')
        self.send_header('Content-Length', str(len(data)))
        self.end_headers()
        self.wfile.write(data)
        print(f'  <- {code} {len(data)}B' + (' +cookie' if cookie else ''), flush=True)

    def do_GET(self):
        u = urllib.parse.urlparse(self.path)
        q = {k: v[0] for k, v in urllib.parse.parse_qs(u.query, keep_blank_values=True).items()}
        if u.path == '/_scenario':
            with LOCK:
                STATE.update(scenario=q.get('name', 'otp_empty200'), otp=None, cookie=None,
                             requests=[], token=None)
                if STATE['scenario'] in ('google_active', 'google_token_only'):
                    STATE['token'] = 'MOCK_UPI_TOKEN'
            return self.reply(200)
        if u.path == '/_log':
            data = '\n'.join(STATE['requests']).encode()
            self.send_response(200)
            self.send_header('Content-Length', str(len(data)))
            self.end_headers()
            return self.wfile.write(data)
        cookie = ''
        for part in (self.headers.get('Cookie') or '').split(';'):
            k, _, v = part.strip().partition('=')
            if k == 'JIBE_ACS_COOKIE':
                cookie = v
        shown = {k: (v if k not in ('token', 'IMEI', 'IMSI', 'OTP', 'msisdn') else '<redacted>') for k, v in q.items()}
        line = f'{STATE["scenario"]}: {sorted(shown.items())} cookie={"yes" if cookie else "no"} ua={self.headers.get("User-Agent")}'
        print('->', line, flush=True)
        with LOCK:
            STATE['requests'].append(line)
            self.handle_acs(q, cookie)

    def handle_acs(self, q, cookie):
        sc = STATE['scenario']
        if q.get('token') and q.get('token') == STATE['token']:
            # Token renewal (RCC.07 re-configuration with the stored token).
            if sc == 'renewal_fail':
                return self.reply(200, config_xml(0, None))
            STATE['token'] = 'MOCKTOKEN' + str(random.randint(10**6, 10**7))
            return self.reply(200, config_xml(int(q.get('vers', '1') or 1) + 1, STATE['token']))
        if sc.startswith('google_'):
            return self.reply(400)
        if 'OTP' in q:
            if not cookie or cookie != STATE['cookie']:
                return self.reply(403)
            if sc == 'wrong_otp' or q['OTP'] != STATE['otp']:
                return self.reply(200, config_xml(0, None))
            STATE['token'] = 'MOCKTOKEN' + str(random.randint(10**6, 10**7))
            return self.reply(200, config_xml(1, STATE['token']))
        if sc == 'disabled':
            return self.reply(200, config_xml(0, None))
        if sc == 'rate_limited':
            return self.reply(429)
        if sc == 'network_auth':
            STATE['token'] = 'MOCKTOKEN' + str(random.randint(10**6, 10**7))
            return self.reply(200, config_xml(1, STATE['token']))
        if sc == 'otp_needs_msisdn' and not q.get('msisdn'):
            return self.reply(200, config_xml(0, None))
        STATE['otp'] = str(random.randint(100000, 999999))
        STATE['cookie'] = 'mock' + str(random.randint(10**8, 10**9))
        texts = {
            'otp_511': f'Your RCS verification code is {STATE["otp"]}',
            'otp_custom': f'MyCarrier chat: PIN {STATE["otp"]} - promo 2024 code ignored',
        }
        if sc != 'no_sms':
            send_sms(texts.get(sc, f'Your Messenger verification code is G-{STATE["otp"]}'), 1.5)
        return self.reply(511 if sc == 'otp_511' else 200, '', cookie=STATE['cookie'])


def main():
    global ARGS
    ap = argparse.ArgumentParser()
    ap.add_argument('--serial', required=True)
    ap.add_argument('--port', type=int, default=8099)
    ARGS = ap.parse_args()
    srv = http.server.ThreadingHTTPServer(('127.0.0.1', ARGS.port), H)
    print(f'mock ACS on 127.0.0.1:{ARGS.port}', flush=True)
    srv.serve_forever()


if __name__ == '__main__':
    main()
