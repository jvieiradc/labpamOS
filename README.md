# labpamOS

*[Read this in English](README.en.md)*

Sistema operacional para laboratórios de informática educativa, baseado em
Debian com a interface XFCE. Já vem em português, com os programas
educacionais instalados e organizados em menus por área de ensino, e funciona
sem internet.

O projeto nasceu na pesquisa de mestrado do autor na Universidade Federal do
Ceará (UFC), concluída em 2023. Veja a [pesquisa](#pesquisa) e o
[histórico](docs/historico.md).

## O que vem instalado

| Menu | Exemplos |
|---|---|
| Ensino de Ciências | Kalzium, KStars, Stellarium, Marble, Step |
| Ensino de Matemática | GeoGebra, KAlgebra, KBruch, Kig, KmPlot |
| Ensino de Idiomas | Kanagram, KHangMan, KLettres, KWordQuiz, Parley |
| Ensino de Programação | Scratch, KTurtle, Arduino, Python (IDLE), Squeak |

Também há LibreOffice, GIMP, Audacity, GCompris e eletrônica (Fritzing,
KiCad, QElectroTech). A seleção varia um pouco entre as plataformas; as
listas completas estão em [`docs/pacotes/`](docs/pacotes/).

## Plataformas

| Plataforma | Base | Situação |
|---|---|---|
| [Raspberry Pi 3 e 4](installer-rpi-armhf/README.md) | Raspberry Pi OS 11 (armhf) | Refeita em 2026; falta testar em cartão |
| [TV Box](installer-armhf/README.md) (Rockchip RK3228/RK3229) | Debian 11 (armhf) | Original de 2023, em revisão |
| [PC](installer-amd64/README.md) | Debian 12 (amd64) | Edição de 2023, testada em máquina virtual |

O README de cada plataforma traz a versão, a origem, as alterações e a situação.

**Sobre a versão para PC:** o sistema é de 2023, mas a ISO foi reempacotada em
2026 para poder ser distribuída. O Google Chrome, que não pode ser
redistribuído, deu lugar ao Chromium. Todas as mudanças estão no
[registro das alterações](docs/edicao-2023-pc.md).

### Versão anterior: facedux

O labpamOS é a continuação do **facedux** (2018), feito para PC com base no
Ubuntu 16.04 e a interface XFCE. Ele é preservado aqui pelo valor histórico; a
base não recebe mais atualizações comuns, por isso não é indicado para uso
novo. A imagem não é oferecida para download: este repositório mantém só a
documentação, a lista de pacotes e o código de verificação.

## Baixar e instalar

As imagens ainda não foram publicadas. Elas ficarão no Zenodo, e os links
estarão em [`docs/SHA256SUMS.md`](docs/SHA256SUMS.md), com os códigos de
verificação. O passo a passo está em [`docs/instalacao.md`](docs/instalacao.md).

**Usuário e senha iniciais (Raspberry Pi e PC):** `labpam` / `labpam`. No
Raspberry Pi, troque a senha no primeiro uso. No PC, você cria a sua ao
instalar.

## Estrutura do repositório

| Pasta | Conteúdo |
|---|---|
| [`installer-rpi-armhf/`](installer-rpi-armhf/) | Configuração e scripts da versão Raspberry Pi |
| [`installer-armhf/`](installer-armhf/) | Informações da versão TV Box |
| [`installer-amd64/`](installer-amd64/) | Informações e scripts da versão PC |
| [`labpamOS/`](labpamOS/) | Material original da personalização: menus, atalhos e temas |
| [`checksums/`](checksums/) | Códigos SHA256 das imagens e script de conferência |
| [`docs/`](docs/) | Instalação, geração da imagem, arquitetura, histórico e pacotes |
| [`zenodo/`](zenodo/) | Textos que acompanham as imagens publicadas |

## Licença

Os scripts, a configuração e a documentação originais usam a licença
[MIT](LICENSE). Temas, logotipos e programas de terceiros mantêm as próprias
licenças: veja [`THIRD-PARTY-LICENSES.md`](THIRD-PARTY-LICENSES.md).

## Pesquisa

- **Dissertação:** COSTA NETO, José Vieira da. **Single-board computers e tecnologias open source
  na perspectiva educacional**. 2023. 130 f. Dissertação (Mestrado em Tecnologia
  Educacional) – Universidade Federal do Ceará, Fortaleza, 2023. Disponível em:
  <http://www.repositorio.ufc.br/handle/riufc/73461>.
- **Revisão sistemática:** COSTA NETO, José Vieira da; BARROS FILHO, Edgar Marçal de; SANTANA, José
  Rogério. Single-Board Computers na Educação: uma revisão sistemática da
  literatura. **Research, Society and Development**, v. 10, n. 7, e12410716476,
  2021. DOI: <https://doi.org/10.33448/rsd-v10i7.16476>.

## Como citar

Use o botão "Cite this repository" do GitHub ou o arquivo
[`CITATION.cff`](CITATION.cff).
