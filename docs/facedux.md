# facedux: a origem do labpamOS

O **facedux** é uma distribuição Linux criada por José Vieira da Costa Neto para
os laboratórios de informática da Faculdade de Educação (FACED) da Universidade
Federal do Ceará (UFC). Foi o ponto de partida do
[labpamOS](../README.md).

## Motivação

Em 2017, ao ingressar na UFC como técnico de laboratório, o autor encontrou
computadores com sistemas diferentes, sem padrão de usuários e com programas
ausentes ou desatualizados. Por iniciativa própria, criou o facedux para
**padronizar os computadores dos laboratórios**, começando pela reformulação do
Laboratório de Computação (LACOM).

## O que o facedux trouxe

- **Interface única:** o mesmo ambiente XFCE em todos os computadores.
- **Usuários padronizados:** o mesmo acesso em qualquer máquina do laboratório.
- **Conta individual por aluno:** entrada pelo domínio da rede, com um serviço de
  diretório (Active Directory) em Samba 4 integrado ao sistema.
- **Primeiros programas educacionais:** a ISO de 2018 já inclui alguns, como
  GCompris, Tux Paint, TuxMath, Scratch e Stellarium, ainda sem a organização por
  área de ensino.

O sistema atendeu alunos dos cursos de Pedagogia e da pós-graduação em Educação
da FACED. A [dissertação](http://www.repositorio.ufc.br/handle/riufc/73461) do
autor relata que o uso do LACOM aumentou depois da reestruturação.

## Versões

| Versão | Base | Preservação |
|---|---|---|
| 2017 | Ubuntu 16.04 | Imagem não preservada |
| 1.0, de 1º de agosto de 2018 | Ubuntu 16.04 | ISO arquivada pelo autor |
| Atualização posterior | Ubuntu 18.04 | Imagem não preservada |

A ISO preservada é `facedux-1.0-desktop-amd64.iso` (2,0 GB, 64 bits). A
[lista de pacotes](pacotes/facedux.tsv) e o [código SHA256](SHA256SUMS.md) estão
neste repositório. Ela não é oferecida para download porque inclui o Google
Chrome e a marca Ubuntu, que têm
[restrições de distribuição](../THIRD-PARTY-LICENSES.md).

## Do facedux ao labpamOS

| | facedux | labpamOS |
|---|---|---|
| Foco inicial | Padronizar os laboratórios da FACED | Oferecer um sistema educacional para diferentes equipamentos |
| Base | Ubuntu | Debian |
| Equipamentos | PC | PC, Raspberry Pi e TV Box |
| Programas educacionais | Alguns, sem organização por área | Selecionados na pesquisa e organizados em menus por área de ensino |
| Contexto | Trabalho técnico na FACED | Pesquisa de mestrado no PPGTE/UFC |

## Como citar

> COSTA NETO, José Vieira da. **facedux**. Versão 1.0. Fortaleza, 2018. Sistema
> operacional. Documentação disponível em:
> <https://github.com/jvieiradc/labpamOS/blob/main/docs/facedux.md>.
