#!/bin/bash
# Aplica a personalizacao do labpamOS (referencia: imagem TV Box) no Raspberry Pi OS Bullseye armhf.
# Uso: sudo ./aplicar-config.sh [usuario]   (rodar de dentro da pasta config)
set -euo pipefail
U="${1:-labpam}"; AQUI="$(cd "$(dirname "$0")" && pwd)"
[ "$(id -u)" = 0 ] || { echo "rode com sudo"; exit 1; }
CASA="$(getent passwd "$U" | cut -d: -f6)"; [ -d "$CASA" ] || { echo "usuario $U sem pasta pessoal"; exit 1; }
export DEBIAN_FRONTEND=noninteractive LC_ALL=C.UTF-8

echo "ETAPA pacotes"
# kalgebra nao existe no Raspbian Bullseye (e o kalgebramobile de la vem sem o arquivo principal);
# usa os pacotes do Debian Bullseye armhf, a mesma versao da imagem TV Box
if ! dpkg -s kalgebra 2>/dev/null | grep -q 'ok installed'; then
  T="$(mktemp -d)"; chmod 755 "$T"
  while read -r soma arq; do
    curl -sfL "https://deb.debian.org/debian/$arq" -o "$T/$(basename "$arq")"
    echo "$soma  $T/$(basename "$arq")" | sha256sum -c --quiet
  done < "$AQUI/pacotes-debian.txt"
  apt-get update -q; apt-get install -y -q "$T"/*.deb kalgebramobile-
  rm -rf "$T"
fi

echo "ETAPA idioma"
sed -i -E 's/^# *(pt_BR.UTF-8 UTF-8|en_US.UTF-8 UTF-8)/\1/' /etc/locale.gen
locale-gen
update-locale --reset LANG=pt_BR.UTF-8 LANGUAGE=pt_BR:pt:en
ln -sf /usr/share/zoneinfo/America/Fortaleza /etc/localtime; echo America/Fortaleza > /etc/timezone
sed -i -E 's/^XKBMODEL=.*/XKBMODEL="abnt2"/; s/^XKBLAYOUT=.*/XKBLAYOUT="br"/; s/^XKBVARIANT=.*/XKBVARIANT=""/; s/^XKBOPTIONS=.*/XKBOPTIONS=""/' /etc/default/keyboard

echo "ETAPA logo"
install -m 644 "$AQUI/pixmaps/labpam-logo.png" /usr/share/pixmaps/labpam-logo.png

echo "ETAPA papel de parede"
# imagens do LABPAM ocupam o lugar das do Debian; o desvio evita que uma atualizacao as desfaca
(cd "$AQUI/desktop-base" && find . -type f -printf '%P\n') | while read -r f; do
  d="/usr/share/desktop-base/$f"
  [ -n "$(dpkg-divert --list "$d")" ] || dpkg-divert --local --quiet --rename --divert "$d.debian" --add "$d"
  install -D -m 644 "$AQUI/desktop-base/$f" "$d"
done

echo "ETAPA area de trabalho"
B="$CASA/.config-antes-labpam.tar.gz"
[ -e "$B" ] || tar -C "$CASA" -czf "$B" .config
cp -rT "$AQUI/home/.config" "$CASA/.config"
mkdir -p "$CASA/.local/share"; cp -rT "$AQUI/home/.local/share" "$CASA/.local/share"
[ "$CASA" = /home/labpam ] || sed -i "s#/home/labpam/#$CASA/#g" "$CASA/.config/menus/xfce-applications.menu"
chown -R "$U:$U" "$CASA/.config" "$CASA/.local" "$B"

echo "ETAPA servicos"
# como na TV Box: smartmontools ligado; impressao, braille e sensores instalados, mas desligados
systemctl unmask cups.service cups.socket cups.path cups-browsed brltty lm-sensors smartmontools smartd 2>/dev/null || true
systemctl disable --now cups.socket cups.path cups.service cups-browsed brltty lm-sensors 2>/dev/null || true
systemctl enable smartmontools
[ -s /etc/cups/cupsd.conf ] || install -m 640 -g lp /usr/share/cups/cupsd.conf.default /etc/cups/cupsd.conf
# a TV Box nao bloqueava a tela
apt-get purge -y -q light-locker

echo "ETAPA tela e senha padrao"
mkdir -p /etc/X11/xorg.conf.d; install -m 644 "$AQUI/xorg/10-labpam-fullhd.conf" /etc/X11/xorg.conf.d/
# senha inicial publica, igual ao nome do usuario; trocar depois com passwd
[ "$(passwd -S "$U" | cut -d' ' -f2)" = P ] || echo "$U:$U" | chpasswd

echo "ETAPA som"
install -m 755 "$AQUI/som/labpam-som-hdmi" /usr/local/bin/
install -m 644 "$AQUI/som/labpam-som-hdmi.desktop" /etc/xdg/autostart/

echo "ETAPA entrada grafica"
mkdir -p /etc/lightdm/lightdm.conf.d
printf '[Seat:*]\nautologin-user=%s\nautologin-user-timeout=0\nuser-session=xfce\n' "$U" > /etc/lightdm/lightdm.conf.d/50-labpam-autologin.conf
[ -f /usr/share/xsessions/xfce.desktop ] || { echo "sessao xfce ausente"; exit 1; }
# com entrada automatica nao ha senha para abrir o chaveiro; evita o pedido ao abrir o Chromium
echo 'export CHROMIUM_FLAGS="$CHROMIUM_FLAGS --password-store=basic"' > /etc/chromium.d/labpam
systemctl enable lightdm.service >/dev/null 2>&1 || true
systemctl set-default graphical.target
echo "CONCLUIDO"
