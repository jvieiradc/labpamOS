# labpamOS

*[Leia em português](README.md)*

An operating system for school computer labs, based on Debian with the XFCE
desktop. It comes in Brazilian Portuguese, with educational software installed
and organized into menus by teaching area, and works offline.

labpamOS was developed in the author's master's research at the Federal University
of Ceará (UFC), Brazil, started in December 2020 and completed in 2023, with a
focus on single-board computers. See the [research](#research) and the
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

| Platform | Base |
|---|---|
| [Raspberry Pi 3 and 4](platforms/armhf/raspberry-pi/README.md) | Raspberry Pi OS 11 (armhf) |
| [TV box](platforms/armhf/tv-box/README.md) (Rockchip RK3228/RK3229) | Debian 11 (armhf) |
| [PC](platforms/amd64/pc/README.md) | Debian 12 (amd64) |

Each platform's README (in Portuguese) covers its version, origin and
changes.

**About the PC version:** the system dates from 2023, but the ISO was repackaged
in 2026 so that it could be distributed. Google Chrome, which cannot be
redistributed, was replaced with Chromium. All changes are listed in the
[change record](docs/edicao-2023-pc.md) (in Portuguese).

### Earlier work: facedux

Before the master's program, in 2017 and 2018, the author created
**[facedux](docs/facedux.md)** as part of their job as a laboratory technician at
UFC, to standardize the computers of the School of Education (FACED). Based on
Ubuntu with the XFCE desktop, it brought a single environment to every computer,
standardized users, and individual student logins through an Active Directory
domain running on Samba 4.

facedux was not part of the research, but that experience motivated labpamOS. The 2018 ISO is preserved for its historical value, with
no public download. This repository keeps its [documentation](docs/facedux.md) (in
Portuguese), package list and checksum.

## Download and install

| Platform | Download |
|---|---|
| PC | [Zenodo, DOI 10.5281/zenodo.25767547](https://doi.org/10.5281/zenodo.25767547) |
| Raspberry Pi 3 and 4 | [Zenodo, DOI 10.5281/zenodo.25771195](https://doi.org/10.5281/zenodo.25771195) |
| TV box | Coming soon |

Installation steps are in [`docs/instalacao.md`](docs/instalacao.md) (in
Portuguese), and checksums in [`docs/SHA256SUMS.md`](docs/SHA256SUMS.md).

**Initial user and password (Raspberry Pi and PC):** `labpam` / `labpam`.
On the Raspberry Pi, change the password on first use. On a PC, you create your
own during installation.

## Repository structure

| Folder | Contents |
|---|---|
| [`platforms/`](platforms/) | One folder per architecture and device, with README, scripts and Zenodo texts |
| [`platforms/amd64/pc/`](platforms/amd64/pc/) | PC |
| [`platforms/armhf/raspberry-pi/`](platforms/armhf/raspberry-pi/) | Raspberry Pi 3 and 4 |
| [`platforms/armhf/tv-box/`](platforms/armhf/tv-box/) | TV box |
| [`sources/`](sources/) | Customization sources: menus, launchers, themes and logos |
| [`docs/`](docs/) | Installation, image build, architecture, history, packages and publishing |
| [`checksums/`](checksums/) | SHA256 checksums and verification script |

## License

Original scripts, configuration and documentation are under the
[MIT](LICENSE) license. Third-party themes, logos and programs keep their own
licenses: see [`THIRD-PARTY-LICENSES.md`](THIRD-PARTY-LICENSES.md).

## Research

- **Dissertation (in Portuguese):** COSTA NETO, José Vieira da. **Single-board computers e tecnologias open source
  na perspectiva educacional**. 2023. 130 f. Dissertação (Mestrado em Tecnologia
  Educacional) – Universidade Federal do Ceará, Fortaleza, 2023. Available at:
  <http://www.repositorio.ufc.br/handle/riufc/73461>.
- **Systematic literature review:** COSTA NETO, José Vieira da; BARROS FILHO, Edgar Marçal de; SANTANA, José
  Rogério. Single-Board Computers na Educação: uma revisão sistemática da
  literatura. **Research, Society and Development**, v. 10, n. 7, e12410716476,
  2021. DOI: <https://doi.org/10.33448/rsd-v10i7.16476>.

## Citation

Use GitHub's "Cite this repository" button or [`CITATION.cff`](CITATION.cff).
To cite a specific version, use its DOI:

- **PC:** [10.5281/zenodo.25767548](https://doi.org/10.5281/zenodo.25767548)
- **Raspberry Pi:** [10.5281/zenodo.25771196](https://doi.org/10.5281/zenodo.25771196)
