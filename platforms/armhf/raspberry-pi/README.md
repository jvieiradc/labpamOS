# labpamOS para Raspberry Pi 3 e 4 (armhf)

| | |
|---|---|
| **Versão** | 1.0, de dezembro de 2026 |
| **Arquivo** | `labpamOS-rpi-armhf-bullseye.img.xz` (2,4 GB) |
| **Download** | [Zenodo, DOI 10.5281/zenodo.25771195](https://doi.org/10.5281/zenodo.25771195) |
| **Equipamento** | Raspberry Pi 3 e Raspberry Pi 4, com a mesma imagem |
| **Cartão** | microSD de 16 GB, no mínimo; 32 GB recomendado |
| **Base** | Raspberry Pi OS 11 (Bullseye, 32 bits), interface XFCE |
| **Usuário e senha iniciais** | `labpam` / `labpam` |

## Origem e alterações

A versão original para Raspberry Pi estava pronta e testada na defesa da
[dissertação](../../../docs/historico.md), em maio de 2023, mas a imagem não foi
localizada. Esta versão foi
**refeita em dezembro de 2026**, com os menus e o visual da
[versão TV Box](../tv-box/README.md) sobre o Raspberry Pi OS oficial.
Não é, portanto, uma cópia do sistema de 2023.

Principais diferenças em relação ao Raspberry Pi OS:

- Programas educacionais organizados em menus por área de ensino.
- Português do Brasil, teclado ABNT2, tela em Full HD e som pelo HDMI.
- NetworkManager no lugar do dhcpcd.
- SSH desligado e `sudo` com senha.

Antes de gerar a imagem, foram removidos redes, chaves e registros de uso.

## Instalar

A imagem completa do cartão foi salva em `.img` e compactada em `.xz`. Para
gravar, use o [Raspberry Pi Imager](https://www.raspberrypi.com/software/), que
abre o `.img.xz` sem descompactar:

1. Escolha o modelo do seu Raspberry Pi.
2. No fim da lista de sistemas, escolha **Usar arquivo personalizado** (*Use
   custom*) e selecione o `.img.xz`.
3. Escolha o cartão, ignore a personalização e grave.

**A gravação apaga tudo o que estiver no cartão.** Confira antes o
[código SHA256](../../../docs/SHA256SUMS.md) e troque a senha no primeiro uso. O
[passo a passo completo](../../../docs/instalacao.md#raspberry-pi-3-e-4) detalha cada
tela e o primeiro início.

## Programas

A lista completa, com versões, está em
[`docs/pacotes/raspberry-pi.tsv`](../../../docs/pacotes/raspberry-pi.tsv). As licenças
estão em [Licenças de terceiros](../../../THIRD-PARTY-LICENSES.md).

## Arquivos desta pasta

| Item | Função |
|---|---|
| `config/pacotes.txt` | Programas a instalar |
| `config/instalar-pacotes.sh` | Instala os programas |
| `config/usar-networkmanager.sh` | Troca o dhcpcd pelo NetworkManager |
| `config/aplicar-config.sh` | Aplica idioma, menus, visual, tela, som e serviços |
| `config/pacotes-debian.txt` | Pacotes obtidos do Debian, com SHA256 |
| `scripts/gerar-imagem.sh` | Gera a imagem publicável a partir da cópia de um cartão |

Para refazer a imagem, veja [Como gerar](../../../docs/gerar-imagem.md). A pasta
[`zenodo/`](zenodo/) traz o README que acompanha a imagem e os textos do registro.
As imagens ficam fora do git.
