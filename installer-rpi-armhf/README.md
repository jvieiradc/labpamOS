# labpamOS para Raspberry Pi 3 e 4 (armhf)

| | |
|---|---|
| **Versão** | Candidata de dezembro de 2026 |
| **Arquivo** | `labpamOS-rpi-armhf-bullseye.img.xz` (2,4 GB) |
| **Equipamento** | Raspberry Pi 3 e Raspberry Pi 4, com a mesma imagem |
| **Cartão** | microSD de 16 GB ou mais |
| **Base** | Raspberry Pi OS 11 (Bullseye, 32 bits), interface XFCE |
| **Usuário e senha iniciais** | `labpam` / `labpam` |
| **Situação** | Gerada; falta testar em outro cartão, no Pi 3 e no Pi 4 |

## Origem e alterações

A imagem original de 2023 para Raspberry Pi não foi localizada. Esta versão foi
**refeita em dezembro de 2026**, com os menus e o visual da
[versão TV Box](../installer-armhf/README.md) sobre o Raspberry Pi OS oficial.
Não é, portanto, uma cópia do sistema de 2023.

Principais diferenças em relação ao Raspberry Pi OS:

- Programas educacionais organizados em menus por área de ensino.
- Português do Brasil, teclado ABNT2, tela em Full HD e som pelo HDMI.
- NetworkManager no lugar do dhcpcd.
- SSH desligado e `sudo` com senha.

Antes de gerar a imagem, foram removidos redes, chaves e registros de uso.

## Instalar

Siga o [passo a passo](../docs/instalacao.md#raspberry-pi-3-e-4) e troque a
senha no primeiro uso. Confira antes o [código SHA256](../docs/SHA256SUMS.md).

## Programas

A lista completa, com versões, está em
[`docs/pacotes/raspberry-pi.tsv`](../docs/pacotes/raspberry-pi.tsv). As licenças
estão em [Licenças de terceiros](../THIRD-PARTY-LICENSES.md).

## Arquivos desta pasta

| Item | Função |
|---|---|
| `config/pacotes.txt` | Programas a instalar |
| `config/instalar-pacotes.sh` | Instala os programas |
| `config/usar-networkmanager.sh` | Troca o dhcpcd pelo NetworkManager |
| `config/aplicar-config.sh` | Aplica idioma, menus, visual, tela, som e serviços |
| `config/pacotes-debian.txt` | Pacotes obtidos do Debian, com SHA256 |
| `gerar-imagem.sh` | Gera a imagem publicável a partir da cópia de um cartão |

Para refazer a imagem, veja [Como gerar](../docs/gerar-imagem.md). As imagens
ficam fora do git.
