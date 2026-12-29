# Checksums das imagens

As imagens não ficam versionadas neste repositório (ver `.gitignore` e
`docs/arquitetura.md`). Elas são distribuídas separadamente; os hashes abaixo
permitem conferir a integridade de qualquer cópia, incluindo a hospedada.

**Hospedagem definitiva:** Zenodo (com DOI) para as imagens e GitHub para o
código.

| Plataforma | Registro no Zenodo |
|---|---|
| PC (`003`) | [10.5281/zenodo.25767548](https://doi.org/10.5281/zenodo.25767548) |
| Raspberry Pi 3 e 4 (1.0) | [10.5281/zenodo.25771196](https://doi.org/10.5281/zenodo.25771196) |

| Arquivo | Arquitetura | Tamanho | SHA-256 |
|---|---|---|---|
| `facedux-1.0-desktop-amd64.iso` | amd64 (facedux, predecessor; sem download público) | 2,0 GB | `98b9c5b8b50ba1b39e2b2937a48358021ff64e9244796501666b95fb030db4c5` |
| `labpamOS-1.0-desktop-amd64-003.iso` | amd64 (PC, edição de 2023) | 5,4 GB | `849687884639a653f56c676667b7bad73e9d8f5940b1228ddc276669fb7dc93b` |
| `labpamOS-1.0-desktop-amd64-002.iso` | amd64 (PC, original; sem download público) | 6,2 GB | `4b2d901df28d2794c114f178f3d6cc7b50f1664ec956b3599449e489436eec98` |
| `labpamOS-beta-1.3-armhf-003.gz` | armhf (TV Box, versão anterior; sem download público) | 3,0 GB comprimido / ~7,7 GB descomprimido | `2b1a6fa3ab158fc223ee3260ac7feddbef246a94fa230ad70f3381c295dfe79d` |
| `labpamOS-beta-armhf-004.gz` | armhf (TV Box, edição de 2023) | 3,2 GB comprimido / 7,6 GB descomprimido | `ac9bff236b564383ebed8eb7b8c99873baa2997ac9310d0b2e91a8c44b733639` |
| `lambpamOS-beta-armhf-004.gz` | armhf (TV Box, original; sem download público) | 3,0 GB comprimido / ~7,6 GB descomprimido | `5a6263392c4d857bca611b86d968112a814618156cce7a1eec73a7edc765e63a` |
| `labpamOS-rpi-armhf-bullseye.img.xz` | armhf (Raspberry Pi 3/4) | 2,4 GB comprimido / 9,1 GB descomprimido | `f13d23422ee3d9284260919ccb10dabf576e6302efe4b269b642d15fc41551af` |

SHA-256 da imagem do Raspberry Pi descomprimida: `28f48a2db0017555d3e9d0aa4e6ba8bc3a1034bd667caa2f67b6df214d278e24`

> Nota: `lambpamOS-beta-armhf-004.gz` é o nome original, com erro de digitação. A
> versão publicada, `labpamOS-beta-armhf-004.gz`, tem o nome corrigido e a senha de `root` trocada.

Calculado localmente com `sha256sum` em 2026-09-29 (Raspberry Pi e `labpamOS-beta-armhf-004.gz`: 2026-12-29).

## Conferir com o script

Baixe da pasta [`checksums/`](../checksums/) os arquivos `SHA256SUMS` e
`verificar.sh` e rode, no Linux ou no macOS:

```bash
sh verificar.sh pasta-dos-downloads
```

O script informa se cada imagem está íntegra. No Windows, use o comando
indicado em [instalação](instalacao.md#conferir-o-arquivo-baixado).
