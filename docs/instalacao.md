# Instalação

## Raspberry Pi 3 e 4

**Você precisa de** um cartão microSD, um leitor de cartão e um monitor HDMI.
**Gravar a imagem apaga tudo o que estiver no cartão.**

| Cartão | Uso |
|---|---|
| 16 GB | Mínimo. O sistema ocupa cerca de 9 GB, e sobram cerca de 6 GB |
| 32 GB ou mais | Recomendado, com mais espaço para arquivos e novos programas |

Recomendamos o [Raspberry Pi Imager](https://www.raspberrypi.com/software/),
programa gratuito para Windows, macOS e Linux. Ele abre o arquivo `.img.xz`
diretamente: **não é preciso descompactar**.

### Gravar o cartão

1. Baixe o arquivo `.img.xz` e confira o
   [código de verificação](#conferir-o-arquivo-baixado).
2. Coloque o cartão no computador e abra o Raspberry Pi Imager.
3. Em **Dispositivo**, escolha o seu modelo (Raspberry Pi 3 ou 4) e avance.
4. Em **Sistema operacional**, vá ao fim da lista, escolha **Usar arquivo
   personalizado** (*Use custom*) e selecione o `.img.xz`.
5. Em **Armazenamento**, escolha o cartão. Confira o nome e o tamanho, porque
   tudo nele será apagado.
6. Se o programa oferecer personalização, escolha **Ignorar personalização**
   (*Skip customisation*). A imagem já vem configurada.
7. Inicie a gravação (*Write*), confirme que o cartão será apagado e aguarde
   também a verificação.

Os nomes dos botões podem variar conforme a versão do programa. Estes são os da
2.1.

### Primeiro início

1. Coloque o cartão no Raspberry Pi, ligue o monitor e só depois a energia.
2. O sistema ocupa o espaço livre do cartão e reinicia sozinho. Não desligue
   durante esse processo.

Usuário e senha iniciais: `labpam` / `labpam`. Para trocar a senha, abra o
terminal e digite `passwd`.

**Fonte de energia:** use uma fonte de boa qualidade, principalmente no Pi 4.
Fonte ou cabo fracos podem causar travamentos.

**SSH:** vem desligado. Para ligar, crie um arquivo vazio chamado `ssh` na
partição de boot do cartão. Troque a senha antes.

## PC

**Você precisa de** um computador de 64 bits, um pendrive de 8 GB ou mais e
cerca de 20 GB livres no disco. **Gravar a ISO apaga o pendrive.**

1. Baixe a ISO e confira o código de verificação (abaixo).
2. Grave no pendrive com o [balenaEtcher](https://etcher.balena.io/) ou o
   [Rufus](https://rufus.ie/) (no Rufus, escolha o modo **Imagem DD**).
3. Ligue o computador pelo pendrive e entre com `labpam` / `labpam`. Dá para
   usar o sistema sem instalar.
4. Para instalar, abra **Sistema de Instalação** na área de trabalho.
5. Em **Localização**, troque Madri por uma cidade do Brasil.
6. Em **Partições**, a opção **Apagar disco** remove tudo o que há no
   computador. Faça uma cópia dos seus arquivos antes.
7. Crie seu usuário e senha. O usuário `labpam` não fica no sistema instalado.

## TV Box

**Você precisa de** uma TV Box com processador Rockchip RK3228 ou RK3229 e
memória interna eMMC de 8 GB ou mais, um cartão microSD de 16 GB ou mais, teclado
USB e monitor HDMI. **O sistema que está na TV Box será apagado.**

A imagem é instalada com o [Multitool](https://github.com/paolosabatino/multitool),
programa livre que inicia a TV Box pelo cartão. A versão pronta para RK322x está no
[fórum do Armbian](https://forum.armbian.com/topic/34923-csc-armbian-for-rk322x-tv-box-boards/).

1. Grave o Multitool no cartão microSD, com o balenaEtcher ou programa parecido.
2. Coloque o cartão na TV Box desligada e ligue. O menu do Multitool deve aparecer.
3. Escolha **Backup flash** para guardar uma cópia do sistema original. Isso também
   cria a pasta `backups` no cartão.
4. Escolha **Shutdown**, leve o cartão ao computador e copie a cópia do sistema
   original para um lugar seguro.
5. Copie `labpamOS-beta-armhf-004.gz` para a pasta `backups` da partição
   `MULTITOOL`, **sem descompactar**.
6. Volte o cartão para a TV Box, ligue e escolha **Restore flash**. Selecione a
   memória interna e o arquivo do labpamOS.
7. Ao terminar, escolha **Shutdown**, retire o cartão e ligue a TV Box.

As TV Boxes variam muito, mesmo com o mesmo processador, e algumas podem não
funcionar. As que usam memória NAND, em vez de eMMC, não são compatíveis com esse
método.

### Primeiro uso

Usuário e senha iniciais: `labpam` / `labpam`. O acesso remoto (SSH) vem ligado, e
as chaves são iguais em todas as cópias. No primeiro uso, abra o terminal, troque a
senha e gere chaves novas:

```bash
passwd
sudo rm /etc/ssh/ssh_host_*
sudo dpkg-reconfigure openssh-server
```

Se não for usar o acesso remoto, desligue-o: `sudo systemctl disable --now ssh`.

O administrador (`root`) vem com uma senha aleatória, que não foi guardada. Para
administrar, use `sudo` com a senha do `labpam`. Se quiser definir uma senha para o
`root`, rode `sudo passwd root`.

## Conferir o arquivo baixado

Compare o resultado com o código em [`SHA256SUMS.md`](SHA256SUMS.md):

- Linux: `sha256sum arquivo.img.xz`
- Windows (PowerShell): `Get-FileHash arquivo.img.xz`
- macOS: `shasum -a 256 arquivo.img.xz`

Se for diferente, baixe de novo.
