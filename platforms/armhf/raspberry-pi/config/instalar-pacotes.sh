#!/bin/bash
# Instala no Raspberry Pi OS os programas da imagem da TV Box.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive LC_ALL=C
mkdir -p /etc/NetworkManager/conf.d
# evita que o NetworkManager dispute a rede cabeada durante a instalacao
printf '[keyfile]\nunmanaged-devices=interface-name:eth0\n' > /etc/NetworkManager/conf.d/00-instalacao.conf
O="-y -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold -o Acquire::Retries=5"
echo "ETAPA indices"; dpkg --configure -a; apt-get update
echo "ETAPA download"; apt-get $O --download-only install $(cat "$(dirname "$0")/pacotes.txt")
echo "ETAPA instalacao"; apt-get $O install $(cat "$(dirname "$0")/pacotes.txt")
apt-get clean; sync; echo "ETAPA concluida"
