#!/bin/bash
# Uso: limpar.sh <pasta do sistema extraido>. Remove dados de uso e desliga o SSH.
set -euo pipefail
R="$(realpath "$1")"; [ "$R" != / ] && [ -f "$R/etc/debian_version" ] && [ -d "$R/home/labpam" ]
# a pagina inicial do Firefox passa a valer para todos, sem carregar um perfil usado
mkdir -p "$R/etc/firefox/policies"
printf '{"policies":{"Homepage":{"URL":"https://www.ufc.br/","Locked":false,"StartPage":"homepage"}}}\n' > "$R/etc/firefox/policies/policies.json"
for H in "$R/home/labpam" "$R/etc/skel" "$R/root"; do
  rm -rf "$H"/.mozilla "$H"/.cache "$H"/.viminfo "$H"/.wget-hsts "$H"/.ICEauthority "$H"/.Xauthority "$H"/.bash_history "$H"/.gnupg "$H"/.ssh \
    "$H"/.config/pulse "$H"/.config/GIMP "$H"/.config/google-chrome "$H"/.config/gtk-2.0/gtkfilechooser.ini "$H"/.local/share/gvfs-metadata "$H"/.local/share/icc "$H"/.local/share/recently-used.xbel
done
rm -f "$R"/etc/NetworkManager/system-connections/* "$R"/etc/ssh/ssh_host_* "$R"/var/lib/systemd/random-seed
find "$R/var/lib/NetworkManager" -type f ! -name NetworkManager-intern.conf -delete
rm -rf "$R"/var/lib/bluetooth/*:* "$R"/var/lib/dhcp/*.leases "$R"/var/log/installer "$R"/var/log/journal/* "$R"/tmp/* "$R"/var/tmp/* "$R"/run/* "$R"/run/.containerenv
rm -rf "$R"/var/lib/apt/lists/*_* "$R"/var/cache/apt/*.bin "$R"/var/cache/apt/archives/*.deb "$R"/var/backups/*
find "$R/var/log" -type f \( -name '*.gz' -o -name '*.[0-9]' -o -name '*.old' \) -delete; find "$R/var/log" -type f -exec truncate -s 0 {} +
rm -rf "$R"/var/lib/lightdm/.Xauthority "$R"/var/lib/lightdm/.cache "$R"/var/lib/lightdm/.config/pulse
# base de moleculas baixada pelo cron semanal (400 MB); o sistema baixa de novo se precisar
rm -f "$R"/var/cache/libcifpp/*
: > "$R/etc/machine-id"; : > "$R/etc/resolv.conf"
# SSH desligado por padrao (a senha inicial e publica); ao ligar, cria as chaves do proprio computador
rm -f "$R"/etc/systemd/system/multi-user.target.wants/ssh.service "$R"/etc/systemd/system/sshd.service "$R"/etc/systemd/system/sockets.target.wants/ssh.socket
for d in "$R"/etc/rc[2-5].d; do for l in "$d"/S*ssh; do [ -L "$l" ] && mv "$l" "$d/K01ssh"; done; done; true
mkdir -p "$R/etc/systemd/system/ssh.service.d"
printf '[Service]\nExecStartPre=\nExecStartPre=/usr/bin/ssh-keygen -A\nExecStartPre=/usr/sbin/sshd -t\n' > "$R/etc/systemd/system/ssh.service.d/chaves.conf"
# os menus de ensino leem os nomes em /etc/skel/.local, que so o administrador podia abrir: apareciam sem nome
chmod 755 "$R/etc/skel/.local" "$R/etc/skel/.local/share"
find "$R/etc/skel/.local" -perm -002 ! -type l -exec chmod o-w {} +
