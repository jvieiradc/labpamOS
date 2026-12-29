#!/bin/bash
# Roda DENTRO do sistema extraido (chroot ou container): troca o Google Chrome pelo Chromium.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive LC_ALL=C.UTF-8
printf '#!/bin/sh\nexit 101\n' > /usr/sbin/policy-rc.d; chmod +x /usr/sbin/policy-rc.d   # nao iniciar servicos
trap 'rm -f /usr/sbin/policy-rc.d' EXIT
dpkg-query -W -f '${Package}\n' | sort > /tmp/antes
rm -f /etc/apt/sources.list.d/google-chrome.list /etc/apt/trusted.gpg.d/google-chrome.gpg /etc/default/google-chrome /etc/cron.daily/google-chrome
# repositorio extinto (404): fazia falhar o apt update
rm -f /etc/apt/sources.list.d/penguins-eggs.list /etc/apt/trusted.gpg.d/penguins-eggs.gpg
if dpkg -s google-chrome-stable >/dev/null 2>&1; then apt-get purge -y google-chrome-stable; fi
apt-get update
apt-get install -y --no-install-recommends chromium chromium-l10n chromium-sandbox
update-alternatives --set x-www-browser /usr/bin/chromium; update-alternatives --set gnome-www-browser /usr/bin/chromium
rm -rf /opt/google; mkdir -p /opt
# atalhos do menu e do painel, para o usuario atual e para os novos
for H in /etc/skel /home/labpam; do
  sed -i 's/google-chrome\.desktop/chromium.desktop/' "$H/.config/menus/xfce-applications.menu"
  L="$H/.config/xfce4/panel/launcher-15/16902598812.desktop"
  { cat /usr/share/applications/chromium.desktop; } > "$L"
  sed -i '0,/^\[Desktop Action/{/^Type=/a X-XFCE-Source=file:///usr/share/applications/chromium.desktop
}' "$L"
done
chown -R labpam:users /home/labpam/.config
dpkg-query -W -f '${Package}\n' | sort > /tmp/depois
echo "== pacotes que sairam/entraram"; diff /tmp/antes /tmp/depois | grep '^[<>]' || true
rm -f /tmp/antes /tmp/depois; dpkg --audit; chromium --version
