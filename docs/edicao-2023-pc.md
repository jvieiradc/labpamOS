# Edição de 2023 para PC: registro das alterações

Esta edição preserva o labpamOS para PC de 2023, fruto da
[pesquisa de mestrado](historico.md) do autor. Na defesa,
em 26 de maio, a versão para PC já estava pronta e testada. A ISO original (`002`),
de 2 de agosto, reúne os aprimoramentos feitos depois. A base, os programas educacionais, os menus e o visual são
os da época. Para poder ser distribuída, a ISO foi reempacotada em dezembro de
2026, com as alterações listadas aqui.

## As duas ISOs

| | Original (`002`) | Para publicação (`003`) |
|---|---|---|
| Gerada em | 2 de agosto de 2023 | 29 de dezembro de 2026 |
| Tamanho | 6,2 GB | 5,4 GB |
| Navegadores | Firefox e Google Chrome | Firefox e Chromium |
| Distribuição | Arquivada pelo autor, sem download | Pública, pelo Zenodo |

Os códigos SHA256 das duas estão em [`SHA256SUMS.md`](SHA256SUMS.md).

## O que mudou e por quê

### Obrigatório para distribuir

| Mudança | Motivo |
|---|---|
| Google Chrome trocado pelo Chromium 156 | O Chrome é proprietário, e os [termos do Google](https://policies.google.com/terms) não permitem distribuir cópias |

O Chromium é o único programa posterior a 2023 na ISO. Ele usa a página inicial
padrão do Debian.

### Privacidade e segurança

| Mudança | Motivo |
|---|---|
| Perfis de navegador, históricos, registros e dados de rede removidos | Eram dados de uso do computador em que o sistema foi montado |
| Página inicial do Firefox (UFC) definida na configuração do sistema | Mantém a página original sem levar o perfil usado |
| SSH desligado por padrão | A senha inicial é pública |

### Correções e redução de tamanho

| Mudança | Motivo |
|---|---|
| Permissão de leitura corrigida em `/etc/skel/.local` | Os nomes dos menus de ensino, escritos em 2023, não apareciam para o usuário comum |
| Kernel 6.1.0-9 removido | Estava duplicado. Ficou o 6.1.0-10, também de 2023, que já iniciava a ISO original |
| Endereço de atualização do penguins-eggs removido | Saiu do ar e causava erro ao atualizar o sistema. O programa continua instalado |
| Dados de referência da `libcifpp` removidos (400 MB) | São arquivos públicos sobre estruturas de moléculas, usados por um pacote do R. O sistema pode baixá-los de novo |
| Compactação em `xz` no lugar de `zstd` | Arquivo menor. O uso pela ISO e a instalação podem ficar mais lentos em computadores antigos |

Fora o navegador e o kernel duplicado, os pacotes e as versões são os mesmos da
`002`.

## Como a ISO foi criada

A original foi gerada com o [penguins-eggs](https://penguins-eggs.net/) 9.5.14,
programa que transforma um sistema instalado em uma ISO com o instalador
**Calamares**. A `003` mantém o mesmo instalador e segue a mesma montagem. Os
scripts estão em [`platforms/amd64/pc/scripts/`](../platforms/amd64/pc/scripts/).

## Testes

Feitos em máquina virtual, em 29 de dezembro de 2026:

| Teste | Resultado |
|---|---|
| Início pela ISO em UEFI | Funcionou |
| Nomes dos menus de ensino | Corretos |
| Início em BIOS, instalação completa em BIOS e abertura do Chromium | Funcionaram em uma montagem anterior da `003`, antes da correção dos menus |
| Instalação em UEFI | Não testada |
| Computador real | Não testado |

## Limitações conhecidas

- Os programas são de 2023 e não trazem as correções de segurança posteriores,
  exceto o Chromium. Atualize o sistema depois de instalar.
- O instalador sugere Madri como localização; troque por uma cidade do Brasil.

## Melhorias para uma versão futura

Não foram aplicadas, para preservar a edição:

- Atualizar os pacotes do sistema: mais de 700 têm versão mais nova.
- Sugerir uma cidade do Brasil no instalador.
- Dar ao instalador a identidade visual do labpamOS; hoje usa a do
  penguins-eggs.
- Retirar programas técnicos pouco usados em sala, para reduzir o tamanho.
- Migrar para uma base Debian mais nova.
