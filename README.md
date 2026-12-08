# Research Intelligence: how a data steward can guide decisions by measuring their own group

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24977658.svg)](https://doi.org/10.5281/zenodo.24977658)

Poster for the ETH Zurich Data Stewardship Symposium, 9 December 2026.

Citations show the reach of papers, but they say little about how a research
group works. Research leaves metadata behind as a side effect: commits,
published datasets, supervision records and funding proposals. The Global
Health Engineering group at ETH Zurich collects this metadata in the open
[`ghedata`](https://github.com/Global-Health-Engineering/ghedata) R package
and analyses it to inform decisions on training, supervision and which
funding calls to apply for. The poster shows three such insights and
four steps for doing the same in another group.

## Rendering the poster

The poster needs [Quarto](https://quarto.org) and R with the packages
`ghedata`, `dplyr`, `tidyr`, `ggplot2`, `scales`, `svglite` and `qrcode`.

```sh
quarto render poster.qmd
```

All numbers and plots are computed from `ghedata` when the poster is rendered.

## How to cite

Clavijo Daza, A., Schöbitz, L., Walder, C., & Tilley, E. (2026). *Research
Intelligence: how a data steward can guide decisions by measuring their own
group*. Poster presented at the ETH Zurich Data Stewardship Symposium 2026.
Zenodo. <https://doi.org/10.5281/zenodo.24977658>

The DOI always points to the latest version of the poster. Citation metadata
is also in [CITATION.cff](CITATION.cff).

## Licence

The content of this repository is licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); see
[LICENSE.md](LICENSE.md). The logos in `img/` are not covered and remain the
property of ETH Zurich and of Global Health Engineering.
