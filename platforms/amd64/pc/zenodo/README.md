# labpamOS 1.0 para PC (edição de 2023)

Sistema operacional para laboratórios de informática educativa.

- **Arquivo:** `labpamOS-1.0-desktop-amd64-003.iso`
- **Base:** Debian 12, 64 bits, interface XFCE

## Instalar

1. Use um pendrive de 8 GB ou mais. Tudo nele será apagado.
2. Grave a ISO com o balenaEtcher ou o Rufus (no Rufus, modo Imagem DD).
3. Ligue o computador pelo pendrive. Dá para usar o sistema sem instalar.
4. Para instalar, abra "Sistema de Instalação" na área de trabalho.
5. Em Localização, troque Madri por uma cidade do Brasil.
6. A opção "Apagar disco" remove tudo o que há no computador. Faça antes uma
   cópia dos seus arquivos.

## Acesso

- **Usuário da ISO:** `labpam`
- **Senha:** `labpam`

Ao instalar, você cria seu próprio usuário e senha.

## Conferir o download

- **Linux ou macOS:** deixe a ISO, o `SHA256SUMS` e o `verificar.sh` na
  mesma pasta e rode `sh verificar.sh`.
- **Windows (PowerShell):** rode `Get-FileHash labpamOS-1.0-desktop-amd64-003.iso`.

O resultado deve ser igual ao que está no arquivo `SHA256SUMS`.

## Origem e alterações

O labpamOS foi desenvolvido na pesquisa de mestrado do autor na Universidade
Federal do Ceará (UFC), iniciada em dezembro de 2020 e defendida em 26 de maio
de 2023, quando o sistema já estava pronto e testado. A motivação veio de um
trabalho anterior, o facedux (2017-2018), que o autor criou como técnico da UFC
para padronizar os laboratórios de informática da Faculdade de Educação.

A ISO original (002), de 2 de agosto de 2023, reúne os aprimoramentos feitos
depois da defesa. Esta ISO (003) foi reempacotada em dezembro de 2026 para
distribuição.

### Obrigatório para distribuir

- Google Chrome trocado pelo Chromium 156, porque os termos do Google não
  permitem distribuir cópias do Chrome.

### Privacidade e segurança

- Perfis de navegador, históricos, registros e dados de rede removidos.
- Página inicial do Firefox (UFC) mantida pela configuração do sistema.
- SSH desligado por padrão, porque a senha inicial é pública.

### Correções e redução de tamanho

- Nomes dos menus de ensino corrigidos: não apareciam para o usuário comum.
- Kernel duplicado 6.1.0-9 removido; ficou o 6.1.0-10, também de 2023.
- Endereço de atualização do penguins-eggs removido, por estar fora do ar.
- Dados de referência da libcifpp removidos (400 MB); podem ser baixados de
  novo pelo sistema.
- Compactação em xz, para um arquivo menor.

Os demais programas são de 2023 e não trazem as correções de segurança
posteriores. Atualize o sistema depois de instalar.

## Pesquisa

- **Trabalho anterior (facedux):**
  <https://github.com/jvieiradc/labpamOS/blob/main/docs/facedux.md>
- **Dissertação:** <http://www.repositorio.ufc.br/handle/riufc/73461>
- **Revisão sistemática:** <https://doi.org/10.33448/rsd-v10i7.16476>

## Licenças

A ISO reúne programas de terceiros, cada um com a sua licença, disponível no
sistema em `/usr/share/doc/<pacote>/copyright`.

Código e documentação: <https://github.com/jvieiradc/labpamOS>
