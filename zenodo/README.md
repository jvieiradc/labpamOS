# Publicação no Zenodo

Um registro por plataforma, cada um com seu DOI. Novas versões entram pelo
botão **New version** do mesmo registro.

## Arquivos do registro do Raspberry Pi

1. `labpamOS-rpi-armhf-bullseye.img.xz`
2. `labpamOS-rpi-armhf-bullseye.img.sha256`
3. [`LEIA-ME-raspberry-pi.txt`](LEIA-ME-raspberry-pi.txt)

## Campos do formulário

| Campo | Valor |
|---|---|
| Resource type | Software |
| Title | labpamOS para Raspberry Pi 3 e 4 |
| Creator | Vieira da Costa Neto, José (UFC) |
| Description | Texto abaixo |
| License | Other (Open): a imagem reúne programas com licenças diferentes |
| Keywords | tecnologias educacionais; Debian; XFCE; Raspberry Pi; laboratórios educacionais |
| Language | Portuguese |
| Related works | *Is supplemented by*: https://github.com/jvieiradc/labpamOS |

### Descrição

> O labpamOS é um sistema operacional para laboratórios de informática
> educativa, baseado em Debian com a interface XFCE. Vem em português do
> Brasil, com programas educacionais organizados em menus de Ciências,
> Matemática, Idiomas e Programação, e funciona sem internet.
>
> Esta imagem serve para o Raspberry Pi 3 e o Raspberry Pi 4 e exige um cartão
> de 16 GB ou mais. Usuário e senha iniciais: labpam / labpam. Troque a senha
> no primeiro uso.
>
> O projeto nasceu na pesquisa de mestrado do autor na Universidade Federal do
> Ceará (UFC). O código, a documentação e as licenças dos programas estão no
> GitHub.

## Registro do PC (edição de 2023)

Arquivos: `labpamOS-1.0-desktop-amd64-003.iso`, `SHA256SUMS` e `verificar.sh`.
Os campos são os mesmos, com o título **labpamOS 1.0 para PC (edição de 2023)**
e a descrição:

> O labpamOS é um sistema operacional para laboratórios de informática
> educativa, com a interface XFCE e programas educacionais em português.
> Esta é a edição de 2023, com base no Debian 12, preservada como registro da
> pesquisa de mestrado do autor na Universidade Federal do Ceará (UFC).
>
> A ISO inicia sem instalar e inclui um instalador. Usuário e senha da ISO:
> labpam / labpam. As mudanças em relação à ISO original e as instruções estão
> no GitHub.

## Antes de clicar em Publish

- [ ] Imagem testada em outro cartão, no Pi 3 e no Pi 4
- [ ] Nenhum dado pessoal na imagem
- [ ] Licenças revisadas
- [ ] SHA256 igual ao de [`docs/SHA256SUMS.md`](../docs/SHA256SUMS.md)

Depois de publicado, os arquivos não podem ser trocados livremente. Copie o DOI
para o README, o `SHA256SUMS.md` e o `CITATION.cff`.
