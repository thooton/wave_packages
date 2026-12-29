# python3 shoot.py explore.html out/ : a PNG of every phone, at the phone's own 240x320.
# THUMBS may name a folder of <id>.jpg to use instead of fetching the pictures.
import sys,os
from playwright.sync_api import sync_playwright
page_,out=sys.argv[1],sys.argv[2]
os.makedirs(out,exist_ok=True)
D=os.path.dirname(os.path.abspath(__file__));T=os.environ.get('THUMBS','')
with sync_playwright() as p:
    b=p.chromium.launch(executable_path='/usr/bin/google-chrome',args=['--allow-file-access-from-files']);g=b.new_page(viewport=dict(width=1100,height=900),device_scale_factor=1)
    def r(route):
        f=os.path.join(T,route.request.url.rsplit('/',1)[1])
        route.fulfill(path=f,content_type='image/jpeg') if T and os.path.exists(f) else route.continue_()
    g.route('**cloudfront.net/**',r)
    g.on('console',lambda m:print(m.text)); g.on('pageerror',lambda e:print('ERR',e))
    g.goto('file://'+os.path.join(D,page_));g.evaluate('document.fonts.ready');g.wait_for_timeout(1500)
    for s in g.query_selector_all('.set'):
        i=s.get_attribute('id')
        for k,e in enumerate(s.query_selector_all('.ph')): e.screenshot(path=f'{out}/{i}-{k+1}.png')
    b.close()
