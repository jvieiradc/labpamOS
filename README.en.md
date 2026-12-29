# labpamOS

*[Leia em português](README.md)*

An operating system for school computer labs, based on Debian with the XFCE
desktop. It comes in Brazilian Portuguese, with educational software installed
and organized into menus by teaching area, and works offline.

The project grew out of the author's master's research at the Federal
University of Ceará (UFC), Brazil, completed in 2023. See the
[history](docs/historico.md) (in Portuguese).

## What is included

| Menu | Examples |
|---|---|
| Science | Kalzium, KStars, Stellarium, Marble, Step |
| Mathematics | GeoGebra, KAlgebra, KBruch, Kig, KmPlot |
| Languages | Kanagram, KHangMan, KLettres, KWordQuiz, Parley |
| Programming | Scratch, KTurtle, Arduino, Python (IDLE), Squeak |

LibreOffice, GIMP, Audacity, GCompris and electronics tools (Fritzing, KiCad,
QElectroTech) are also included. The selection varies slightly by platform;
full lists are in [`docs/pacotes/`](docs/pacotes/).

## Platforms

| Platform | Base | Status |
|---|---|---|
| Raspberry Pi 3 and 4 | Raspberry Pi OS 11 (armhf) | Release candidate, under test |
| TV box (Rockchip RK3228/RK3229) | Debian 11 (armhf) | Ready, under review for release |
| PC | Debian 12 (amd64) | Ready, under review for release |

### Earlier version: facedux

labpamOS continues **facedux** (2018), built for PCs on Ubuntu 16.04 with the
XFCE desktop. It is preserved here for its historical value; its base no longer
receives regular updates, so it is not recommended for new installations. The
image is not offered for download: this repository keeps only its
documentation, package list and checksum.

## Download and install

The images have not been published yet. They will be hosted on Zenodo, with
links and checksums in [`docs/SHA256SUMS.md`](docs/SHA256SUMS.md).
Installation steps are in [`docs/instalacao.md`](docs/instalacao.md) (in
Portuguese).

**Initial user and password (Raspberry Pi and PC):** `labpam` / `labpam`.
On the Raspberry Pi, change the password on first use. On a PC, you create your
own during installation.

## Repository structure

| Folder | Contents |
|---|---|
| [`installer-rpi-armhf/`](installer-rpi-armhf/) | Raspberry Pi configuration and scripts |
| [`installer-armhf/`](installer-armhf/) | TV box notes |
| [`installer-amd64/`](installer-amd64/) | PC notes |
| [`labpamOS/`](labpamOS/) | Original customization material: menus, launchers and themes |
| [`checksums/`](checksums/) | SHA256 checksums and verification script |
| [`docs/`](docs/) | Installation, image build, architecture, history and packages |
| [`zenodo/`](zenodo/) | Texts that accompany the published images |

## License

Original scripts, configuration and documentation are under the
[MIT](LICENSE) license. Third-party themes, logos and programs keep their own
licenses: see [`THIRD-PARTY-LICENSES.md`](THIRD-PARTY-LICENSES.md).

## Citation

Use GitHub's "Cite this repository" button or [`CITATION.cff`](CITATION.cff).
