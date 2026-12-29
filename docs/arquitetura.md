# Arquitetura

## Onde fica cada coisa

- **GitHub:** scripts, configuração e documentação.
- **Zenodo:** imagens de disco, grandes demais para o git. Cada plataforma
  terá um registro próprio, com DOI, para evoluir no seu ritmo.

## Plataformas

| Plataforma | Base | Observações |
|---|---|---|
| Raspberry Pi 3 e 4 | Raspberry Pi OS 11 (armhf) | Uma só imagem para os dois modelos |
| TV Box | Debian 11 (armhf) | SoC Rockchip RK3228/RK3229; referência de menus e aparência |
| PC | Debian 12 (amd64) | ISO inicializável |
| facedux (2018) | Ubuntu 16.04 (amd64) | Versão anterior, preservada como histórico |

## Raspberry Pi

A versão parte do Raspberry Pi OS oficial, que fornece kernel, firmware e
inicialização. Por cima entram os pacotes, os menus e o visual da versão TV
Box. O sistema da TV Box não foi copiado inteiro porque a parte de
inicialização dela é específica do hardware Rockchip.

- Programas em 32 bits (armhf); kernel de 32 bits no Pi 3 e de 64 bits no Pi 4.
- NetworkManager no lugar do dhcpcd, para o ícone de rede na área de trabalho.
- Tela em Full HD, som pelo HDMI, teclado ABNT2 e português do Brasil.
- KAlgebra vem do Debian, com SHA256 conferido, pois não existe no repositório
  Raspbian Bullseye.
- [`pi4-fonte-fraca.txt`](../installer-rpi-armhf/config/boot/pi4-fonte-fraca.txt)
  traz um ajuste opcional que reduz o consumo do Pi 4.

O processo está em [`gerar-imagem.md`](gerar-imagem.md).

## Pendências antes de publicar

- **Raspberry Pi:** testar a imagem final em outro cartão, no Pi 3 e no Pi 4.
- **TV Box:** remover dados de uso e corrigir o nome do arquivo
  (`lambpamOS`).
- **PC e facedux:** verificar dados pessoais e resolver a presença do Google Chrome (ver
  [licenças](../THIRD-PARTY-LICENSES.md)).
- **Depois:** atualizar a base Debian.
