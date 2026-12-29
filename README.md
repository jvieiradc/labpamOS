# labpamOS

*[Read this in English](README.en.md)*

Sistema operacional para laboratórios de informática educativa, baseado em
Debian com a interface XFCE. Já vem em português, com os programas
educacionais instalados e organizados em menus por área de ensino, e funciona
sem internet.

O labpamOS foi desenvolvido na pesquisa de mestrado do autor na Universidade
Federal do Ceará (UFC), iniciada em dezembro de 2020 e concluída em 2023, com foco
em computadores de placa única (*single-board computers*). Veja a
[pesquisa](#pesquisa) e o [histórico](docs/historico.md).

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

| Plataforma | Base |
|---|---|
| [Raspberry Pi 3 e 4](platforms/armhf/raspberry-pi/README.md) | Raspberry Pi OS 11 (armhf) |
| [TV Box](platforms/armhf/tv-box/README.md) (Rockchip RK3228/RK3229) | Debian 11 (armhf) |
| [PC](platforms/amd64/pc/README.md) | Debian 12 (amd64) |

O README de cada plataforma traz a versão, a origem e as alterações.

**Sobre a versão para PC:** o sistema é de 2023, mas a ISO foi reempacotada em
2026 para poder ser distribuída. O Google Chrome, que não pode ser
redistribuído, deu lugar ao Chromium. Todas as mudanças estão no
[registro das alterações](docs/edicao-2023-pc.md).

### Trabalho anterior: facedux

Antes do mestrado, em 2017 e 2018, o autor criou o **[facedux](docs/facedux.md)**
em seu trabalho como técnico de laboratório na UFC, para padronizar os
computadores da Faculdade de Educação (FACED). Com base no Ubuntu e interface
XFCE, ele trouxe um ambiente único para todos os computadores, usuários
padronizados e a entrada de cada aluno com a própria conta, por um domínio Active
Directory em Samba 4.

O facedux não fazia parte da pesquisa, mas essa experiência motivou o labpamOS. A ISO de 2018 está preservada pelo valor histórico, sem
download público. Este repositório mantém a [documentação](docs/facedux.md), a
lista de pacotes e o código de verificação.

## Baixar e instalar

| Plataforma | Download |
|---|---|
| PC | [Zenodo, DOI 10.5281/zenodo.25767547](https://doi.org/10.5281/zenodo.25767547) |
| Raspberry Pi 3 e 4 | [Zenodo, DOI 10.5281/zenodo.25771195](https://doi.org/10.5281/zenodo.25771195) |
| TV Box | Em preparação |

O passo a passo está em [`docs/instalacao.md`](docs/instalacao.md), e os códigos
de verificação, em [`docs/SHA256SUMS.md`](docs/SHA256SUMS.md).

**Usuário e senha iniciais (Raspberry Pi e PC):** `labpam` / `labpam`. No
Raspberry Pi, troque a senha no primeiro uso. No PC, você cria a sua ao
instalar.

## Estrutura do repositório

| Pasta | Conteúdo |
|---|---|
| [`platforms/`](platforms/) | Uma pasta por arquitetura e equipamento, com README, scripts e textos do Zenodo |
| [`platforms/amd64/pc/`](platforms/amd64/pc/) | PC |
| [`platforms/armhf/raspberry-pi/`](platforms/armhf/raspberry-pi/) | Raspberry Pi 3 e 4 |
| [`platforms/armhf/tv-box/`](platforms/armhf/tv-box/) | TV Box |
| [`sources/`](sources/) | Fontes da personalização: menus, atalhos, temas e logotipos |
| [`docs/`](docs/) | Instalação, geração da imagem, arquitetura, histórico, pacotes e publicação |
| [`checksums/`](checksums/) | Códigos SHA256 das imagens e script de conferência |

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
[`CITATION.cff`](CITATION.cff). Para citar uma versão específica,
use o DOI dela:

- **PC:** [10.5281/zenodo.25767548](https://doi.org/10.5281/zenodo.25767548)
- **Raspberry Pi:** [10.5281/zenodo.25771196](https://doi.org/10.5281/zenodo.25771196)
