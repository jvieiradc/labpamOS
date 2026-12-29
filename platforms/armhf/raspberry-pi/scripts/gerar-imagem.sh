#!/bin/bash
# Gera a imagem publicavel do labpamOS (Raspberry Pi) a partir da copia de um cartao pronto.
# Nao precisa de root. Entrada na pasta de trabalho: boot.img e rootfs.img (copias das particoes 1 e 2).
#   dd if=/dev/mmcblk0p1 of=boot.img bs=4M ; e2image -ra /dev/mmcblk0p2 rootfs.img
# Uso: gerar-imagem.sh <pasta de trabalho> <nome da imagem>
set -euo pipefail
cd "$1"; NOME="$2"; M="$PWD/montado"; ID=4c504f53   # identificador do disco; cada aparelho troca no 1o boot
[ -s boot.img ] && [ -s rootfs.img ]
desmonta(){ mountpoint -q "$M" && fusermount3 -u "$M"; for i in $(seq 30); do fuser -s limpo.img 2>/dev/null || break; sleep 1; done; }
trap desmonta EXIT

echo "ETAPA copia de trabalho"; cp --reflink=auto --sparse=always rootfs.img limpo.img; cp boot.img boot-limpo.img
e2fsck -fp limpo.img || [ $? -le 1 ]

echo "ETAPA limpeza"; mkdir -p "$M"; fuse2fs -o fakeroot,rw limpo.img "$M"; R="$M"; H="$R/home/labpam"
[ -f "$R/etc/debian_version" ] && [ -d "$H" ]
# redes e identidade deste aparelho
rm -f "$R"/etc/NetworkManager/system-connections/* "$R"/etc/ssh/ssh_host_* "$R"/etc/wpa_supplicant/*.antes "$R"/etc/resolv.conf.bak
printf 'ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=netdev\nupdate_config=1\ncountry=BR\n' > "$R/etc/wpa_supplicant/wpa_supplicant.conf"
find "$R"/var/lib/NetworkManager -type f ! -name NetworkManager-intern.conf -delete
find "$R"/var/lib/dhcpcd "$R"/var/lib/dhcp -type f -delete 2>/dev/null || true
rm -rf "$R"/var/lib/bluetooth/*:*
: > "$R/etc/machine-id"; [ -L "$R/var/lib/dbus/machine-id" ] || rm -f "$R/var/lib/dbus/machine-id"
rm -f "$R/var/lib/systemd/random-seed"
# acesso: SSH desligado (criar arquivo "ssh" na particao de boot para ligar) e sudo com senha
rm -rf "$H/.ssh"; rm -f "$R/etc/sudoers.d/010_pi-nopasswd"
rm -f "$R/etc/systemd/system/multi-user.target.wants/ssh.service" "$R/etc/systemd/system/sshd.service"
for d in "$R"/etc/rc[2-5].d; do [ -L "$d/S01ssh" ] && mv "$d/S01ssh" "$d/K01ssh"; done
# rastros de uso; o arquivo de troca guarda memoria e e recriado sozinho
rm -f "$R/var/swap" "$H"/.Xauthority "$H"/.ICEauthority "$H"/.xsession-errors* "$H"/.bash_history "$R"/root/.bash_history
rm -rf "$H/.cache" "$H/.config/pulse" "$H/.config/labpam-som-hdmi" "$H/.local/share/icc" "$R"/root/.cache "$R"/var/lib/lightdm/.cache "$R"/var/lib/lightdm/.config/pulse "$R"/var/lib/lightdm/.Xauthority
rm -rf "$R"/var/log/journal/* "$R"/tmp/* "$R"/var/tmp/* "$R"/var/lib/systemd/coredump/* "$R"/var/lib/systemd/timers/*
find "$R/var/log" -type f \( -name '*.gz' -o -name '*.1' -o -name '*.old' -o -name 'labpam*' \) -delete
find "$R/var/log" -type f -exec truncate -s 0 {} +
rm -rf "$R"/var/backups/* "$R"/var/spool/anacron/* "$R"/var/lib/apt/lists/*_* "$R"/var/cache/apt/*.bin "$R"/var/cache/apt/archives/*.deb
sed -i "s/PARTUUID=[0-9a-f]*-/PARTUUID=$ID-/" "$R/etc/fstab"
grep PARTUUID "$R/etc/fstab"; desmonta; trap - EXIT

echo "ETAPA boot"
mtype -i boot-limpo.img ::cmdline.txt | tr -d '\r\n' | sed -E "s/PARTUUID=[0-9a-f]*-/PARTUUID=$ID-/; s/ (quiet|panic=[0-9]+|init=[^ ]*)//g; s#\$# quiet init=/usr/lib/raspberrypi-sys-mods/firstboot\n#" > cmdline.txt
mcopy -o -i boot-limpo.img cmdline.txt ::cmdline.txt; cat cmdline.txt; mdir -b -i boot-limpo.img :: | grep -vE '\.(dtb|elf|dat|img|bin)$'

echo "ETAPA reducao"   # diario novo, pastas refeitas (-D) e copia so dos blocos em uso: nada apagado sobra na imagem
e2fsck -fy limpo.img >/dev/null || [ $? -le 1 ]
tune2fs -O ^has_journal limpo.img >/dev/null; e2fsck -fyD limpo.img >/dev/null || [ $? -le 1 ]
resize2fs -M limpo.img 2>&1 | tail -1
B=$(dumpe2fs -h limpo.img 2>/dev/null | awk '/^Block count/{print $3}'); resize2fs limpo.img $((B+102400)) 2>&1 | tail -1
rm -f raiz-final.img; e2image -ra limpo.img raiz-final.img >/dev/null 2>&1; tune2fs -j raiz-final.img >/dev/null; e2fsck -fn raiz-final.img | tail -1
S=$(( ( $(dumpe2fs -h raiz-final.img 2>/dev/null | awk '/^Block count/{print $3}') * 8 + 8191 ) / 8192 * 8192 ))

echo "ETAPA montagem"; rm -f "$NOME"; truncate -s $(( (532480+S)*512 )) "$NOME"
printf 'label: dos\nlabel-id: 0x%s\nunit: sectors\nstart=8192,size=524288,type=c\nstart=532480,size=%s,type=83\n' $ID $S | sfdisk -q "$NOME"
# Codigo de boot padrao do MBR. O Pi nao o usa, mas sem ele o parted do 1o boot troca o
# identificador do disco, e a ampliacao da particao e as chaves do SSH falham.
echo '+rgAEI7QvACwuAAAjtiOwPu+AHy/AAa5AALzpOohBgAAvr4HOAR1C4PGEIH+/gd18+sWtAKwAbsAfLKAinQBi0wCzRPqAHwAAOv+' | base64 -d | dd of="$NOME" conv=notrunc status=none
[ "$(sfdisk --disk-id "$NOME")" = "0x$ID" ]
dd if=boot-limpo.img of="$NOME" bs=1M seek=4 conv=notrunc status=none
dd if=raiz-final.img of="$NOME" bs=1M seek=260 conv=notrunc,sparse status=none
sfdisk -l "$NOME" | tail -3; ls -lsh "$NOME"; echo CONCLUIDO
