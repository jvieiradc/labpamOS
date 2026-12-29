# Publicação no Zenodo

Um registro por plataforma, cada um com seu DOI. Novas versões entram pelo botão
**New version** do mesmo registro.

| Plataforma | Formulário e descrição | Arquivo que acompanha a imagem | Situação |
|---|---|---|---|
| PC | [`pc.md`](pc.md) | [`LEIA-ME-pc.txt`](LEIA-ME-pc.txt) | Pronta para publicar |
| Raspberry Pi | [`raspberry-pi.md`](raspberry-pi.md) | [`LEIA-ME-raspberry-pi.txt`](LEIA-ME-raspberry-pi.txt) | Aguarda teste em cartão |
| TV Box | A preparar | A preparar | Aguarda [revisão](../installer-armhf/README.md) |

## Campos iguais em todos os registros

| Campo | Valor |
|---|---|
| Resource type | Software |
| Creator | da Costa Neto, José Vieira (UFC), com o ORCID |
| License | Other (Open): a imagem reúne programas com licenças diferentes |
| Language | Portuguese |
| Related works | *Is supplemented by*: https://github.com/jvieiradc/labpamOS |

## Antes de clicar em Publish

- [ ] Imagem testada: PC em máquina virtual; Raspberry Pi no Pi 3 e no Pi 4
- [ ] Nenhum dado pessoal na imagem
- [ ] Licenças revisadas
- [ ] Alterações registradas na descrição e no LEIA-ME
- [ ] SHA256 igual ao de [`docs/SHA256SUMS.md`](../docs/SHA256SUMS.md)

Depois de publicado, os arquivos não podem ser trocados livremente. Copie o DOI
para os READMEs, o `SHA256SUMS.md` e o `CITATION.cff`.
