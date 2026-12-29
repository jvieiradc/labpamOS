# labpamOS para PC (amd64)

| | |
|---|---|
| **Versão** | 1.0, edição de 2023 (ISO `003`) |
| **Arquivo** | `labpamOS-1.0-desktop-amd64-003.iso` (5,4 GB) |
| **Download** | [Zenodo, DOI 10.5281/zenodo.25767547](https://doi.org/10.5281/zenodo.25767547) |
| **Equipamento** | Computadores de 64 bits, com BIOS ou UEFI |
| **Base** | Debian 12, interface XFCE 4.18 |
| **Usuário e senha da ISO** | `labpam` / `labpam` |

A ISO inicia pelo pendrive sem instalar nada e inclui o instalador Calamares.

## Origem e alterações

O sistema é fruto da [pesquisa de mestrado](../../../docs/historico.md) do autor,
defendida em 26 de maio de 2023, quando a versão para PC já estava pronta e
testada. A ISO original (`002`), de 2 de agosto do mesmo ano, reúne os
aprimoramentos feitos depois da defesa.

A `003` é a mesma edição, **reempacotada em dezembro de 2026 para poder ser
distribuída**. A mudança obrigatória foi trocar o Google Chrome, cujos termos
não permitem distribuir cópias, pelo Chromium. Também saíram dados de uso e o
SSH passou a vir desligado. A lista completa, com o motivo de cada mudança,
está em [Edição de 2023 para PC](../../../docs/edicao-2023-pc.md).

## Instalar

Siga o [passo a passo](../../../docs/instalacao.md#pc). Ao instalar, você cria seu
usuário e senha. Confira antes o [código SHA256](../../../docs/SHA256SUMS.md).

## Programas

A lista completa, com versões, está em
[`docs/pacotes/pc.tsv`](../../../docs/pacotes/pc.tsv). As licenças estão em
[Licenças de terceiros](../../../THIRD-PARTY-LICENSES.md).

## Arquivos desta pasta

A pasta [`scripts/`](scripts/) traz os scripts usados para gerar a `003` a partir da
`002`, nesta ordem:

| Script | Função |
|---|---|
| `trocar-navegador.sh` | Troca o Google Chrome pelo Chromium |
| `remover-kernel-antigo.sh` | Remove o kernel duplicado |
| `limpar.sh` | Remove dados de uso, desliga o SSH e corrige os menus |
| `montar-iso.sh` | Compacta o sistema e monta a ISO |

A pasta [`zenodo/`](zenodo/) traz o README que acompanha a ISO e os textos do
registro. As imagens ficam fora do git.

## Trabalho anterior: facedux

Antes do labpamOS, o autor criou o [facedux](../../../docs/facedux.md) (2017–2018), em
seu trabalho como técnico, para padronizar os laboratórios da Faculdade de Educação
da UFC. A ISO 1.0, de 2018, está preservada, sem download público. Pacotes:
[`facedux.tsv`](../../../docs/pacotes/facedux.tsv).
