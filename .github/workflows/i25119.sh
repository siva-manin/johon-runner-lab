#!/bin/bash
echo "=== ID ==="; id; hostname
echo "=== LOGIN TESTS ==="
for cred in 'maninorg:Manin123*' 'siva@test.maninorg.com:Manin123*' 'dhoni@test.maninorg.com:Manin123*'; do
  u=${cred%%:*}; p=${cred#*:}
  for form in login user; do
    : > /tmp/cj; : > /tmp/h; : > /tmp/b
    echo "--- user=$u field=$form"
    curl -sk -m 15 -D /tmp/h -o /tmp/b -c /tmp/cj -b /tmp/cj --data "$form=$u&pass=$p&goto_uri=/" 'https://127.0.0.1:2083/login/?login_only=1'
    head -1 /tmp/h
    grep -iE '^(location|set-cookie):' /tmp/h | head -3
    grep -oE 'cpsess[0-9]+' /tmp/h /tmp/b 2>/dev/null | head -1
    head -c 220 /tmp/b; echo
  done
done
echo "=== UAPI WITH maninorg ==="
: > /tmp/cj; : > /tmp/h; : > /tmp/b
curl -sk -m 15 -D /tmp/h -o /tmp/b -c /tmp/cj --data 'login=maninorg&pass=Manin123*&goto_uri=/' 'https://127.0.0.1:2083/login/?login_only=1'
echo "---headers---"; head -1 /tmp/h; grep -iE '^(location|set-cookie):' /tmp/h | head -3
CPS=$(grep -oE 'cpsess[0-9]+' /tmp/h /tmp/b 2>/dev/null | head -1 | sed 's/.*://')
echo "CPS=$CPS"
if [ -n "$CPS" ]; then
  curl -sk -m 20 -b /tmp/cj "https://127.0.0.1:2083/$CPS/execute/Fileman/list_files?dir=%2Fhome%2Fmaninorg" -o /tmp/uapi.json -w 'uapi_http=%{http_code}\n'
  head -c 900 /tmp/uapi.json; echo
fi
echo "=== FTPS ==="
curl -sk -m 20 -v --ftp-ssl --ftp-pasv -u 'siva@test.maninorg.com:Manin123*' ftp://127.0.0.1/ 2>&1 | head -30
echo "=== USERS/DOCROOTS ==="
ls -la /var/cpanel/userdata/maninorg 2>&1 | head -50
grep -RhiE 'documentroot|servername|serveralias' /var/cpanel/userdata/maninorg 2>/dev/null | head -100
echo "=== DONE ==="
