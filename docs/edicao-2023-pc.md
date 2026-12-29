# Edição de 2023 para PC (preservação)

Esta edição registra o labpamOS como foi concluído em 2023, para quem quiser
conhecer, baixar e instalar. A base e os programas educacionais são os da
época. Não é uma versão nova.

## Como foi criada

A ISO original foi gerada em 2 de agosto de 2023 com o
[penguins-eggs](https://penguins-eggs.net/) 9.5.14, que transforma um sistema
instalado em uma ISO. Ela inicia sem instalar nada e traz o instalador
**Calamares**, que grava o sistema no computador.

A ISO `003` parte da `002`, mantém o mesmo instalador e segue a mesma montagem.

## O que mudou da 002 para a 003

| Mudança | Motivo |
|---|---|
| Google Chrome trocado pelo Chromium | O Chrome não pode ser redistribuído. O Chromium é a versão atual do Debian 12 |
| SSH desligado por padrão | A senha inicial é pública |
| Perfis de navegador, históricos, registros e dados de rede removidos | Privacidade |
| Página inicial do Firefox (UFC) definida por configuração do sistema | Mantém o comportamento sem levar o perfil usado |
| Permissão corrigida em `/etc/skel/.local` | Os menus de ensino apareciam sem os nomes em português |
| Repositório antigo do penguins-eggs removido | Saiu do ar e fazia a atualização do sistema falhar |
| Kernel 6.1.0-9 removido | Estava duplicado; o sistema usa o 6.1.0-10 |
| Dados científicos baixados automaticamente removidos (`libcifpp`, 400 MB) | O sistema baixa de novo se precisar |
| Compactação em `xz` no lugar de `zstd` | Arquivo menor. O uso direto pela ISO e a instalação podem ficar mais lentos em computadores antigos |

## Testes

Feitos em máquina virtual em 29/12/2026: início pela ISO em BIOS e UEFI, e
instalação completa em BIOS (cerca de 10 minutos). No sistema instalado foram
conferidos a entrada, o SSH desligado e o Firefox. Os nomes dos menus e a
abertura do Chromium foram conferidos no uso direto pela ISO. Falta testar em
um computador real e instalar em UEFI.

## Melhorias para uma versão futura

Não foram aplicadas, para preservar a edição:

- Atualizar os pacotes do sistema: mais de 700 têm versão mais nova.
- Sugerir uma cidade do Brasil no instalador; hoje ele sugere Madri.
- Pedir a troca da senha inicial na primeira entrada.
- Dar ao instalador a identidade visual do labpamOS; hoje usa a do
  penguins-eggs.
- Retirar programas técnicos pouco usados em sala, para reduzir o tamanho.
- Migrar para uma base Debian mais nova.

## Refazer a ISO

Os scripts em [`installer-amd64/`](../installer-amd64/) registram o processo:

1. `trocar-navegador.sh` e `remover-kernel-antigo.sh`: rodam dentro do sistema
   extraído da ISO.
2. `limpar.sh`: remove dados de uso e desliga o SSH.
3. `montar-iso.sh`: compacta e monta a nova ISO.
