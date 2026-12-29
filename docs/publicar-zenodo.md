# Publicação no Zenodo

Um registro por plataforma, cada um com seu DOI. Novas versões entram pelo botão
**New version** do mesmo registro.

| Plataforma | Formulário e descrição | Arquivo que acompanha a imagem |
|---|---|---|
| PC | [`registro.md`](../platforms/amd64/pc/zenodo/registro.md) | [`README.md`](../platforms/amd64/pc/zenodo/README.md) |
| Raspberry Pi | [`registro.md`](../platforms/armhf/raspberry-pi/zenodo/registro.md) | [`README.md`](../platforms/armhf/raspberry-pi/zenodo/README.md) |
| TV Box | [`registro.md`](../platforms/armhf/tv-box/zenodo/registro.md) | [`README.md`](../platforms/armhf/tv-box/zenodo/README.md) |

## Campos iguais em todos os registros

| Campo | Valor |
|---|---|
| Resource type | Software |
| Creator | Family name: Vieira da Costa Neto; Given names: José; Affiliation: Universidade Federal do Ceará; ORCID: 0000-0002-1579-8882 |
| License | Other (Open): a imagem reúne programas com licenças diferentes |
| Language | Portuguese |
| Related works | *Is supplemented by*: https://github.com/jvieiradc/labpamOS (URL) |
| Related works | *Is documented by*: http://www.repositorio.ufc.br/handle/riufc/73461 (URL, dissertação) |
| Related works | *References*: 10.33448/rsd-v10i7.16476 (DOI, revisão sistemática) |

## Antes de clicar em Publish

- [ ] Imagem testada: PC em máquina virtual; Raspberry Pi no Pi 3 e no Pi 4
- [ ] Nenhum dado pessoal na imagem
- [ ] Licenças revisadas
- [ ] Alterações registradas na descrição e no README
- [ ] SHA256 igual ao de [`docs/SHA256SUMS.md`](SHA256SUMS.md)

Depois de publicado, os arquivos não podem ser trocados livremente. Copie o DOI
para os READMEs, o `SHA256SUMS.md` e o `CITATION.cff`.
