# Instalação

## Raspberry Pi 3 e 4

**Você precisa de** um cartão microSD de 16 GB ou mais, um leitor de cartão e
um monitor HDMI. **Gravar a imagem apaga tudo o que estiver no cartão.**

1. Baixe o arquivo `.img.xz` e confira o código de verificação (abaixo).
2. No [Raspberry Pi Imager](https://www.raspberrypi.com/software/), escolha
   **Usar imagem personalizada** e selecione o `.img.xz`, sem descompactar.
3. Escolha o cartão e grave **sem aplicar personalizações**: a imagem já vem
   configurada.
4. Coloque o cartão no Raspberry Pi, ligue o monitor e só depois a energia.
5. No primeiro início, o sistema ocupa o espaço livre do cartão e reinicia
   sozinho.

Usuário e senha iniciais: `labpam` / `labpam`. Para trocar a senha, abra o
terminal e digite `passwd`.

**Fonte de energia:** use uma fonte de boa qualidade, principalmente no Pi 4.
Fonte ou cabo fracos podem causar travamentos.

**SSH:** vem desligado. Para ligar, crie um arquivo vazio chamado `ssh` na
partição de boot do cartão. Troque a senha antes.

## TV Box e PC

As instruções serão publicadas junto com as imagens.

## Conferir o arquivo baixado

Compare o resultado com o código em [`SHA256SUMS.md`](SHA256SUMS.md):

- Linux: `sha256sum arquivo.img.xz`
- Windows (PowerShell): `Get-FileHash arquivo.img.xz`
- macOS: `shasum -a 256 arquivo.img.xz`

Se for diferente, baixe de novo.
