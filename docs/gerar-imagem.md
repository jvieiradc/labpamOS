# Como gerar a imagem do Raspberry Pi

A imagem é feita a partir de um cartão configurado e testado. Todo o trabalho
acontece em uma cópia; o cartão original não é alterado.

## 1. Preparar o cartão

1. Grave o Raspberry Pi OS Lite Bullseye armhf (a versão usada foi
   `2024-10-22-raspios-bullseye-armhf-lite`) e crie o usuário `labpam`.
2. Copie `platforms/armhf/raspberry-pi/config/` para o Raspberry Pi e, dentro dela:

   ```bash
   sudo ./instalar-pacotes.sh
   sudo ./usar-networkmanager.sh
   sudo ./aplicar-config.sh labpam
   ```

3. Reinicie e teste. Depois desligue e leve o cartão ao computador.

## 2. Copiar o cartão

Troque `mmcblk0` pelo dispositivo do seu cartão (confira com `lsblk`):

```bash
mkdir trabalho && cd trabalho
sudo dd if=/dev/mmcblk0p1 of=boot.img bs=4M
sudo e2image -ra /dev/mmcblk0p2 rootfs.img
sudo chown "$USER" boot.img rootfs.img
```

O `e2image` copia só os blocos em uso, por isso é mais rápido que copiar o
cartão inteiro.

## 3. Gerar a imagem

Requer `e2fsprogs`, `fuse2fs`, `mtools` e `sfdisk`. Não precisa de root.

```bash
platforms/armhf/raspberry-pi/scripts/gerar-imagem.sh trabalho labpamOS-rpi-armhf-bullseye.img
```

O script remove redes, chaves, registros e históricos, desliga o SSH, reduz o
sistema, reativa a expansão automática no primeiro início e monta a imagem.

## 4. Compactar e publicar

```bash
xz -T0 -6 -k labpamOS-rpi-armhf-bullseye.img
sha256sum labpamOS-rpi-armhf-bullseye.img.xz
```

Antes de publicar, teste a imagem em outro cartão, no Pi 3 e no Pi 4, e
confirme que não restaram senhas de rede nem chaves. Registre o código em
[`SHA256SUMS.md`](SHA256SUMS.md).
