# labpamOS beta 004 para TV Box (edição de 2023)

Sistema operacional para laboratórios de informática educativa.

## Instalar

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

## Acesso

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

## Conferir o download

- **Linux ou macOS:** deixe a imagem, o `SHA256SUMS` e o `verificar.sh` na
  mesma pasta e rode `sh verificar.sh`.
- **Windows (PowerShell):** rode `Get-FileHash labpamOS-beta-armhf-004.gz`.

O resultado deve ser igual ao que está no arquivo `SHA256SUMS`.

## Origem e alterações

O labpamOS foi desenvolvido na pesquisa de mestrado do autor na Universidade
Federal do Ceará (UFC), iniciada em dezembro de 2020 e concluída em 2023.
A motivação veio de um trabalho anterior, o facedux (2017-2018), que o autor
criou como técnico da UFC para padronizar os laboratórios de informática da
Faculdade de Educação.

Esta imagem é a cópia da memória interna de uma TV Box, feita em janeiro de 2023. Em
dezembro de 2026, a senha do administrador (`root`) foi trocada por uma aleatória, e o
nome do arquivo foi corrigido. O restante é o sistema de 2023, incluindo os registros
de uso da época.

## Pesquisa

- **Trabalho anterior (facedux):**
  <https://github.com/jvieiradc/labpamOS/blob/main/docs/facedux.md>
- **Dissertação:** <http://www.repositorio.ufc.br/handle/riufc/73461>
- **Revisão sistemática:** <https://doi.org/10.33448/rsd-v10i7.16476>

## Licenças

A imagem reúne programas de terceiros, cada um com a sua licença, disponível
no sistema em `/usr/share/doc/<pacote>/copyright`.

Código e documentação: <https://github.com/jvieiradc/labpamOS>
