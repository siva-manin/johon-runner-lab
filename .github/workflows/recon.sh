id; hostname; uname -a
echo ==HOME==
ls -la /home
echo ==MANINORG==
ls -la /home/maninorg
echo ==BAKS==
find /home/maninorg -maxdepth 4 -name '*.bak-svf' -printf '%p\n' 2>/dev/null | sort
echo ==USERDATA==
ls -la /var/cpanel/userdata/maninorg 2>&1
for f in /var/cpanel/userdata/maninorg/*; do echo "### $f"; cat "$f" 2>&1; done
echo ==CONF-SEARCH==
ls -la /usr/local/lsws/conf 2>&1 | head -40
grep -RniE 'docRoot|DocumentRoot|serverName|vhDomain|vhAliases' /usr/local/lsws/conf 2>/dev/null | head -150
grep -RniE 'DocumentRoot|ServerName|ServerAlias' /etc/apache2 /etc/httpd 2>/dev/null | head -100
echo ==DNS==
for h in ranjana.novapod.in kekkrokep.maninorg.us codelulu.maninorg.com ovid.maninorg.com maninorg.us; do echo "--- $h"; getent hosts "$h" || echo NO_DNS; done
echo ==STATE==
for h in maninorg.com test.maninorg.com codelulu.com test2.maninorg.com test3.maninorg.com hrms.codelulu.com shoplulu.codelulu.com api-shoplulu.codelulu.com admin-shoplulu.codelulu.com seller-shoplulu.codelulu.com uzletimegoldasok.maninorg.com admin-uzletimegoldasok.maninorg.com seller-uzletimegoldasok.maninorg.com api-uzletimegoldasok.maninorg.com novapod.in ranjana.novapod.in kekkrokep.maninorg.us codelulu.maninorg.com; do code=$(curl -sk --max-time 20 -o /tmp/s.html -w '%{http_code}' --resolve "$h:443:167.235.12.115" "https://$h/?v=$RANDOM"); echo "$h code=$code bytes=$(wc -c </tmp/s.html) svf=$(grep -c 'octopay.kutiwa.com/upsp/svf.js' /tmp/s.html)"; done
echo ==END==
