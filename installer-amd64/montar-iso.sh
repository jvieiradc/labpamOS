#!/bin/bash
# Uso: montar-iso.sh <sistema extraido> <arquivos da ISO original> <nova ISO> <rotulo>
# Mesma montagem da ISO original (penguins-eggs), com a compactacao maxima (xz). Requer squashfs-tools, xorriso e isolinux.
set -euo pipefail
R="$1"; I="$2"; O="$3"; V="$4"
rm -f "$I/live/filesystem.squashfs"; rm -rf "$I/[BOOT]"
mksquashfs "$R" "$I/live/filesystem.squashfs" -comp xz -b 1M -Xdict-size 100% -Xbcj x86 -no-progress
xorriso -as mkisofs -J -joliet-long -l -iso-level 3 -isohybrid-mbr /usr/lib/ISOLINUX/isohdpfx.bin -partition_offset 16 -V "$V" \
  -b isolinux/isolinux.bin -c isolinux/boot.cat -no-emul-boot -boot-load-size 4 -boot-info-table \
  -eltorito-alt-boot -e boot/grub/efiboot.img -isohybrid-gpt-basdat -no-emul-boot -o "$O" "$I"
