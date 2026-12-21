#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
printf 'Paste the published Google Form responder link, then press Return: '
IFS= read -r form_url
python3 - "$form_url" <<'PY'
import sys,json
from urllib.parse import urlparse
u=sys.argv[1].strip()
p=urlparse(u)
if p.scheme!='https' or not (p.netloc=='forms.gle' or (p.netloc=='docs.google.com' and '/forms/' in p.path and '/viewform' in p.path)):
    raise SystemExit('Please use the public responder link: forms.gle/... or docs.google.com/forms/.../viewform')
with open('config.js','w',encoding='utf8') as f:
    f.write('// Published Google Form responder link. Responses remain in Google Forms.\nwindow.CHESS_INTEREST_FORM = '+json.dumps(u)+';\n')
print('Form link configured. Next: test it, then commit and push the site.')
PY
