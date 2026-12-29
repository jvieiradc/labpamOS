#!/bin/bash
# Roda DENTRO do sistema extraido: remove o kernel anterior, que ficou duplicado. O 6.1.0-10 e o que inicia a ISO.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive LC_ALL=C.UTF-8
[ -s /boot/vmlinuz-6.1.0-10-amd64 ] && [ -s /boot/initrd.img-6.1.0-10-amd64 ]
P="$(dpkg-query -W -f '${db:Status-Abbrev}${Package}\n' '*6.1.0-9*' | sed -n 's/^ii *//p')"; echo "removendo: $P"
apt-get purge -y $P; dpkg --audit; ls -l /boot /lib/modules
