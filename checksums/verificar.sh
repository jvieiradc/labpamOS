#!/bin/sh
# Confere se as imagens baixadas estao completas e iguais as publicadas.
# Uso: sh verificar.sh [pasta dos arquivos baixados]   (padrao: pasta atual)
# Linux e macOS. Precisa do arquivo SHA256SUMS na mesma pasta deste script.
SOMAS="$(cd "$(dirname "$0")" && pwd)/SHA256SUMS"
[ -f "$SOMAS" ] || { echo "Arquivo SHA256SUMS nao encontrado ao lado do script."; exit 2; }
cd "${1:-.}" || exit 2
if command -v sha256sum >/dev/null 2>&1; then calc() { sha256sum "$1" | cut -d' ' -f1; }
else calc() { shasum -a 256 "$1" | cut -d' ' -f1; }; fi
achou=0; erro=0
while read -r soma nome; do
  case "$soma" in ''|'#'*) continue;; esac
  [ -f "$nome" ] || continue
  achou=1; echo "Conferindo $nome (pode demorar)..."
  if [ "$(calc "$nome")" = "$soma" ]; then echo "  OK: arquivo integro"
  else echo "  ERRO: arquivo diferente do original. Baixe de novo."; erro=1; fi
done < "$SOMAS"
[ "$achou" = 1 ] || { echo "Nenhuma imagem do labpamOS encontrada nesta pasta."; exit 2; }
exit "$erro"
