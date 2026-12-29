#!/bin/bash
# Troca dhcpcd por NetworkManager (icone de rede na area de trabalho), levando as redes ja salvas.
# Com --teste, desfaz sozinho em 150 s se /run/labpam-rede-ok nao for criado.
set -euo pipefail
[ "$(id -u)" = 0 ] || { echo "rode com sudo"; exit 1; }
export LC_ALL=C.UTF-8
python3 -I - <<'PY'
import re,os,uuid
p='/etc/wpa_supplicant/wpa_supplicant.conf'
t=open(p,encoding='utf-8').read() if os.path.exists(p) else ''
for b in re.findall(r'network=\{(.*?)\n\}',t,re.S):
    s=re.search(r'ssid="(.*)"',b); k=re.search(r'^\s*psk=(.*)$',b,re.M); q=re.search(r'priority=(\d+)',b)
    if not(s and k): continue
    s=s.group(1); f='/etc/NetworkManager/system-connections/'+s.replace('/','_')+'.nmconnection'
    c=f"[connection]\nid={s}\nuuid={uuid.uuid5(uuid.NAMESPACE_DNS,s)}\ntype=wifi\nautoconnect-priority={q.group(1) if q else 0}\n\n[wifi]\nmode=infrastructure\nssid={s}\n\n[wifi-security]\nkey-mgmt=wpa-psk\npsk={k.group(1).strip().strip(chr(34))}\n\n[ipv4]\nmethod=auto\n\n[ipv6]\nmethod=auto\n"
    with open(os.open(f,os.O_CREAT|os.O_WRONLY|os.O_TRUNC,0o600),'w',encoding='utf-8') as o: o.write(c)
    os.chmod(f,0o600); print('rede levada:',s)
PY
rm -f /etc/NetworkManager/conf.d/00-instalacao.conf
printf '[device]\nwifi.scan-rand-mac-address=no\n' > /etc/NetworkManager/conf.d/10-labpam.conf
grep -q ieee80211_regdom /boot/cmdline.txt || sed -i '1s/$/ cfg80211.ieee80211_regdom=BR/' /boot/cmdline.txt
if [ "${1:-}" = --teste ]; then
  rm -f /run/labpam-rede-ok
  systemd-run --on-active=150 --unit=labpam-desfaz /bin/bash -c '[ -e /run/labpam-rede-ok ] || { systemctl disable --now NetworkManager; systemctl enable --now dhcpcd; systemctl restart dhcpcd; }'
fi
systemctl disable --now dhcpcd
pkill -f 'wpa_supplicant.*-iwlan0' || true; sleep 1
systemctl enable NetworkManager; systemctl restart wpa_supplicant NetworkManager
echo "NetworkManager ativo"
