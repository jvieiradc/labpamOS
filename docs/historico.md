# Histórico do projeto

## facedux (2017–2018)

O projeto começou em 2017, quando o autor ingressou na UFC e criou o facedux para
padronizar os computadores dos laboratórios da Faculdade de Educação (FACED),
começando pelo Laboratório de Computação (LACOM). Com base no Ubuntu e interface
XFCE, ele unificou o ambiente e os usuários e permitiu a entrada dos alunos por um
domínio Active Directory em Samba 4.

A história completa, as versões e a comparação com o labpamOS estão em
[facedux: a origem do labpamOS](facedux.md).

## labpamOS (versão atual)

Evolução direta do facedux. Mantém a proposta de padronizar os laboratórios e
amplia o foco para os programas educacionais e para outros equipamentos, com Debian como
base e XFCE como interface gráfica. A customização estrutura menus com os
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
| 2017 | Primeira versão do facedux, para padronizar os laboratórios da FACED |
| 1º de agosto de 2018 | facedux 1.0, a ISO preservada |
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
