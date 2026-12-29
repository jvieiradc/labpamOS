# Histórico do projeto

## Antes da pesquisa: facedux (2017–2018)

Em 2017, ao ingressar na UFC como técnico de laboratório, o autor criou o facedux
para padronizar os computadores da Faculdade de Educação (FACED), começando pelo
Laboratório de Computação (LACOM). Era uma ação de trabalho, sem ligação com uma
pesquisa acadêmica. Anos depois, essa experiência motivou o labpamOS.

O que o sistema oferecia, as versões e a comparação com o labpamOS estão na
[página do facedux](facedux.md).

## A pesquisa: labpamOS (2020–2023)

O autor ingressou no mestrado em dezembro de 2020. Na pesquisa, aproveitou a
experiência do facedux para desenvolver um sistema educacional voltado também aos
computadores de placa única, foco da dissertação. O labpamOS usa Debian como base e
XFCE como interface gráfica. A customização estrutura menus com os
softwares educacionais divididos por categoria (Ciências Naturais,
Matemática, Idiomas, Pesquisas Educacionais, além das categorias padrão do
XFCE: Desenvolvimento, Escritório, Eletrônica, Gráficos, Multimídia, Rede,
Jogos, Sistema, etc.).

O labpamOS é o produto educacional da
[dissertação de mestrado](http://www.repositorio.ufc.br/handle/riufc/73461) do
autor, no Programa de Pós-Graduação em Tecnologia Educacional (PPGTE) da
Universidade Federal do Ceará (UFC). O nome vem do Laboratório de Pesquisas e
Avaliações Métricas e Cultura Digital Maker (LABPAM/CDMaker).

| Data | Marco |
|---|---|
| 2017 | Trabalho técnico na FACED: primeira versão do facedux |
| 1º de agosto de 2018 | Trabalho técnico na FACED: facedux 1.0, a ISO preservada |
| Dezembro de 2020 | Ingresso no mestrado, no PPGTE |
| 2021 | Início dos experimentos com computadores de placa única e publicação da [revisão sistemática](https://doi.org/10.33448/rsd-v10i7.16476) |
| 26 de maio de 2023 | Defesa da dissertação, com as versões para PC, Raspberry Pi e TV Box prontas e testadas em seus equipamentos |
| 2 de agosto de 2023 | ISO para PC (`002`), com os aprimoramentos feitos depois da defesa |
| Dezembro de 2026 | Versão Raspberry Pi refeita e ISO do PC reempacotada |

A dissertação previa, para depois da defesa, aprimorar o sistema, o que resultou
na ISO `002`, e disponibilizá-lo em um repositório oficial. Este repositório cumpre essa etapa.

Alvos de hardware:

- **PC (amd64):** `labpamOS-1.0-desktop-amd64-002.iso`, de 2 de agosto de 2023.
  Em dezembro de 2026, foi reempacotada como `003` para distribuição; veja o
  [registro das alterações](edicao-2023-pc.md).
- **TV Box (armhf):** imagens `labpamOS-beta-*-armhf-*.gz`, para hardware
  baseado em SoC Rockchip (RK3228/RK3229, identificado pelos device trees
  presentes na imagem).
- **Raspberry Pi (armhf):** a imagem original, testada em 2023, não foi localizada. A versão foi
  refeita em dezembro de 2026, com a TV Box como referência.
