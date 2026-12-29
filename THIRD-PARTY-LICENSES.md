# Licenças de terceiros

A licença [MIT](LICENSE) deste repositório cobre apenas os scripts, a
configuração e a documentação originais. Todo o resto mantém a própria licença.

## Arquivos de terceiros neste repositório

| Pasta | Origem | Licença |
|---|---|---|
| `sources/desktop-base/` | Pacote `desktop-base` do Debian, com alterações | GPL-2+; algumas partes em GPL-3+ ou CC-BY-SA-3.0 |
| `platforms/armhf/raspberry-pi/config/desktop-base/` | Papéis de parede derivados do tema homeworld do `desktop-base` | GPL-2+ |
| `sources/desktop-base/debian-logos/` | Logotipos do Debian | Regras de uso do Projeto Debian |
| `sources/*.png`, `platforms/armhf/raspberry-pi/config/pixmaps/` e papéis de parede com a marca LABPAM CDMAKER | Laboratório LABPAM | Marca do laboratório; não coberta pela MIT |
| Atalhos `.desktop` | Programas correspondentes, com alterações | Licença de cada programa |

## Programas nas imagens

As imagens reúnem milhares de pacotes; as listas completas estão em
[`docs/pacotes/`](docs/pacotes/). Dentro do sistema, a licença de cada pacote
fica em `/usr/share/doc/<pacote>/copyright`. A tabela resume as licenças
principais declaradas nesses arquivos, lidas na imagem do Raspberry Pi.

| Programa | Licenças principais |
|---|---|
| GeoGebra (4.0) | GPL-3+, CC-BY-SA-3.0+ |
| Kalzium, KGeography, KBruch, KmPlot, Blinken, Kanagram, KHangMan, Kiten, KLettres, KWordQuiz, Parley, Kig, KAlgebra, KTurtle, Rocs, Step | GPL-2+, com partes em LGPL e GFDL |
| KStars | GPL-2, GPL-2+ |
| Marble | LGPL-2.1+ |
| Stellarium | GPL-2+ |
| GCompris | GPL-3+, com mídias em Creative Commons |
| PSPP | GPL-3+ |
| LibreOffice | MPL-2.0 e outras |
| Fritzing | GPL-3+ |
| KiCad | GPL-2+, GPL-3+ |
| QElectroTech, PCB, Arduino | GPL-2+ |
| Scratch 1.4 | GPL-2, MIT, CC-BY-SA-3.0 |
| Minetest | LGPL-2.1+, com mídias em CC-BY-SA-3.0 |
| GIMP | GPL-3+, LGPL-3+ |
| Scribus, VLC, Audacity | GPL-2+ |
| Firefox ESR | MPL-2.0 |
| Chromium | BSD-3-Clause e outras |

OpenUniverse, Squeak, IDLE/Python e Tux Paint não declaram a licença em formato
padronizado; consulte o arquivo `copyright` de cada um.

## Itens que exigem atenção

| Imagem | Item | Situação |
|---|---|---|
| PC (até a 002) e facedux | **Google Chrome** | Programa proprietário; os [termos do Google](https://policies.google.com/terms) não permitem distribuir cópias. Retirado na ISO 003 do PC |
| facedux | Nome e logotipos do Ubuntu | A [política da Canonical](https://canonical.com/legal/intellectual-property-policy) restringe a redistribuição de versões modificadas. A imagem não será publicada |
| PC | Firmwares e `intel-microcode` | Seção `non-free-firmware` do Debian; conferir os termos |
| TV Box | `iozone3` | Seção `non-free` do Debian; a licença permite usar e distribuir, mantido o aviso de autoria. Incluído sem alterações |
| TV Box e Raspberry Pi | Etoys | Seção `non-free` do Debian; o arquivo de licença declara Apache-2.0, Expat e GPL-3+ |
| Raspberry Pi | Firmwares de rede e do dispositivo | Distribuídos com o Raspberry Pi OS; conferir os termos |

Este levantamento é informativo e não substitui uma análise jurídica.
