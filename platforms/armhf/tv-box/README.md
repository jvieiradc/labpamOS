# labpamOS para TV Box (armhf)

| | |
|---|---|
| **Versão** | Beta 004, de 2023 |
| **Arquivo** | `labpamOS-beta-armhf-004.gz` (3,2 GB) |
| **Equipamento** | TV Box com processador Rockchip RK3228 ou RK3229 |
| **Memória interna** | eMMC de 8 GB ou mais |
| **Base** | Debian 11 (32 bits), com Armbian; interface XFCE |
| **Usuário e senha iniciais** | `labpam` / `labpam` |

É a referência de menus e aparência da
[versão Raspberry Pi](../raspberry-pi/README.md).

## Origem e alterações

A imagem é a cópia da memória interna de uma TV Box, feita em janeiro de 2023 com o
[Multitool](https://github.com/paolosabatino/multitool). Para a publicação, em
dezembro de 2026, houve só duas mudanças:

- a senha do administrador (`root`) foi trocada por uma aleatória; use `sudo` com o
  usuário `labpam`;
- o nome do arquivo foi corrigido, de `lambpamOS` para `labpamOS`.

## Instalar

Siga o [passo a passo](../../../docs/instalacao.md#tv-box). Confira antes o
[código SHA256](../../../docs/SHA256SUMS.md).

## Programas

A lista completa, com versões, está em
[`docs/pacotes/tvbox.tsv`](../../../docs/pacotes/tvbox.tsv). As licenças estão em
[Licenças de terceiros](../../../THIRD-PARTY-LICENSES.md).

## Arquivos desta pasta

A pasta [`zenodo/`](zenodo/) traz o README que acompanha a imagem e os textos do registro.
