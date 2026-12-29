# Histórico do projeto

## facedux (predecessor, 2018)

Primeira tentativa de padronizar um sistema operacional para os laboratórios
educacionais. É uma personalização do Ubuntu 16.04 com a interface XFCE, com
programas como GCompris, Tux Paint, TuxMath, Scratch, Stellarium e
LibreOffice. A imagem, somente para PC (amd64), foi gerada em 1º de agosto de
2018: `facedux-1.0-desktop-amd64.iso`.

## labpamOS (versão atual)

Evolução direta do facedux, com a mesma proposta — customizar e padronizar
um sistema operacional para laboratórios educacionais — usando Debian como
base e XFCE como interface gráfica. A customização estrutura menus com os
softwares educacionais divididos por categoria (Ciências Naturais,
Matemática, Idiomas, Pesquisas Educacionais, além das categorias padrão do
XFCE: Desenvolvimento, Escritório, Eletrônica, Gráficos, Multimídia, Rede,
Jogos, Sistema, etc.).

O projeto foi concluído em 2023 como parte da dissertação de mestrado do
autor, no Programa de Pós-Graduação em Tecnologias Educacionais (PPGTE) da
Universidade Federal do Ceará (UFC).

Alvos de hardware:

- **PC (amd64):** `labpamOS-1.0-desktop-amd64-002.iso`, de 2 de agosto de 2023.
  Em dezembro de 2026, foi reempacotada como `003` para distribuição; veja o
  [registro das alterações](edicao-2023-pc.md).
- **TV Box (armhf):** imagens `labpamOS-beta-*-armhf-*.gz`, para hardware
  baseado em SoC Rockchip (RK3228/RK3229, identificado pelos device trees
  presentes na imagem).
- **Raspberry Pi (armhf):** a imagem original não foi localizada. A versão foi
  refeita em dezembro de 2026, com a TV Box como referência.
