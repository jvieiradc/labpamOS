# facedux: o trabalho que motivou o labpamOS

O **facedux** é uma distribuição Linux criada por José Vieira da Costa Neto em seu
trabalho como técnico de laboratório, para os laboratórios de informática da
Faculdade de Educação (FACED) da Universidade Federal do Ceará (UFC).

Ele é anterior à pesquisa de mestrado do autor e não fez parte dela. A experiência
serviu, anos depois, de motivação para o [labpamOS](../README.md).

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
- **Programas educacionais:** incluía alguns, como GCompris, Tux Paint, TuxMath,
  Scratch e Stellarium, sem a divisão por áreas de ensino que veio com o labpamOS.

O sistema atendeu alunos dos cursos de Pedagogia e da pós-graduação em Educação
da FACED. A [dissertação](http://www.repositorio.ufc.br/handle/riufc/73461) do
autor relata que o uso do LACOM aumentou depois da reestruturação.

## Versões

| Versão | Base | Preservação |
|---|---|---|
| 2017 | Ubuntu 16.04 | Imagem não localizada |
| 1.0, de 1º de agosto de 2018 | Ubuntu 16.04 | ISO arquivada pelo autor |
| Atualização posterior | Ubuntu 18.04 | Imagem não localizada |

A ISO preservada é `facedux-1.0-desktop-amd64.iso` (2,0 GB, 64 bits). A
[lista de pacotes](pacotes/facedux.tsv) e o [código SHA256](SHA256SUMS.md) estão
neste repositório. Ela não é oferecida para download porque inclui o Google
Chrome e a marca Ubuntu, que têm
[restrições de distribuição](../THIRD-PARTY-LICENSES.md).

## Do facedux ao labpamOS

O autor ingressou no mestrado do Programa de Pós-Graduação em Tecnologia
Educacional (PPGTE) da UFC em dezembro de 2020. Na pesquisa, aproveitou a
experiência do facedux e a levou para um novo foco: os computadores de placa única
(*single-board computers*) na educação.

| | facedux | labpamOS |
|---|---|---|
| Contexto | Trabalho técnico na FACED | Pesquisa de mestrado no PPGTE |
| Período | 2017 e 2018, com atualização posterior | Mestrado de dezembro de 2020 a 2023 |
| Objetivo | Padronizar os computadores dos laboratórios | Oferecer um sistema educacional, com foco em computadores de placa única |
| Base | Ubuntu | Debian |
| Equipamentos | PC | PC, Raspberry Pi e TV Box |
| Programas educacionais | Alguns, sem divisão por área | Selecionados na pesquisa e divididos em menus por área de ensino |

## Como citar

> COSTA NETO, José Vieira da. **facedux**. Versão 1.0. Fortaleza, 2018. Sistema
> operacional. Documentação disponível em:
> <https://github.com/jvieiradc/labpamOS/blob/main/docs/facedux.md>.
