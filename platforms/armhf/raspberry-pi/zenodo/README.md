# labpamOS para Raspberry Pi 3 e 4

Sistema operacional para laboratórios de informática educativa.

## Instalar

1. Use um cartão microSD de 16 GB, no mínimo. O recomendado é 32 GB, para
   sobrar espaço para arquivos. Tudo no cartão será apagado.
2. Instale e abra o Raspberry Pi Imager:
   <https://www.raspberrypi.com/software/>
3. Escolha o modelo do seu Raspberry Pi (3 ou 4).
4. No fim da lista de sistemas, escolha "Usar arquivo personalizado" (Use
   custom) e selecione o arquivo .img.xz, sem descompactar.
5. Escolha o cartão. Confira o nome e o tamanho.
6. Se aparecer a personalização, escolha "Ignorar personalização" (Skip
   customisation).
7. Grave e aguarde a verificação.
8. Coloque o cartão no Raspberry Pi e ligue o monitor antes da energia. No
   primeiro início, o sistema ajusta o cartão e reinicia sozinho.

## Acesso

- **Usuário:** `labpam`
- **Senha:** `labpam`

Troque a senha no primeiro uso: abra o terminal e digite `passwd`.

## Conferir o download

- **Linux ou macOS:** deixe a imagem, o `SHA256SUMS` e o `verificar.sh` na
  mesma pasta e rode `sh verificar.sh`.
- **Windows (PowerShell):** rode `Get-FileHash labpamOS-rpi-armhf-bullseye.img.xz`.

O resultado deve ser igual ao que está no arquivo `SHA256SUMS`.

## Origem e alterações

O labpamOS foi desenvolvido na pesquisa de mestrado do autor na Universidade
Federal do Ceará (UFC), iniciada em dezembro de 2020 e concluída em 2023.
A motivação veio de um trabalho anterior, o facedux (2017-2018), que o autor
criou como técnico da UFC para padronizar os laboratórios de informática da
Faculdade de Educação.

A imagem original para Raspberry Pi não foi localizada. Esta versão foi refeita
em dezembro de 2026 sobre o Raspberry Pi OS 11, com os menus e o visual da versão
TV Box de 2023. Redes, chaves e registros de uso foram removidos, e o SSH vem
desligado.

## Pesquisa

- **Trabalho anterior (facedux):**
  <https://github.com/jvieiradc/labpamOS/blob/main/docs/facedux.md>
- **Dissertação:** <http://www.repositorio.ufc.br/handle/riufc/73461>
- **Revisão sistemática:** <https://doi.org/10.33448/rsd-v10i7.16476>

## Licenças

A imagem reúne programas de terceiros, cada um com a sua licença, disponível
no sistema em `/usr/share/doc/<pacote>/copyright`.

Código e documentação: <https://github.com/jvieiradc/labpamOS>
