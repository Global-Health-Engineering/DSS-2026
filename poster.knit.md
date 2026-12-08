---
# A0 portrait poster. Render with: quarto render poster.qmd
# The layout lives in _extensions/ghe-poster (Typst template and Lua filter).
title: "Research Intelligence: how a data steward can guide decisions by measuring their own group"
author:
  - name: Adriana Clavijo Daza
    affiliations: "Global Health Engineering, ETH Zurich"
  - name: Lars Schöbitz
    affiliations: "Global Health Engineering, ETH Zurich"
  - name: Colin Walder
  - name: Elizabeth Tilley
    affiliations: "Global Health Engineering, ETH Zurich"
takeaway: "Citations show the reach of papers, not how a group works. We turn the lens on our own processes: the metadata shows what is succeeding and what needs to improve."
logos:
  - path: img/eth-logo.svg
    width: 105mm
  - path: img/ghe-logo.svg
    height: 70mm
contact: "ghe.ethz.ch · Licence: CC BY 4.0"
footer-note: "Data Stewardship Symposium, 9 December 2026"
format: ghe-poster-typst
---


::: {.cell}

:::


:::: {.cols .tinted widths="1,1.35"}
::: {.col}
# Why measure

Citations measure the influence of papers, but they say little about a research group's processes, practices and other outputs such as code, data, teaching and training, or proposals success.

- Research leaves granular and accessible metadata as a side effect: commits, deposits, supervision records, proposals.
- Analysed and plotted, this metadata show where training and supervision efforts are needed, and which funding calls are worth applying for.
:::

::: {.col}
# What and how to measure

::: {.flow sources="Kept by hand: People, Outputs, Proposals; Fetched through APIs: GitHub, Zenodo" hub="ghedata" hub-note="R package, one table per source. Preprocessing is automated." outputs="Plots, Indicators" join="ORCID, DOI" join-label="Joined by identifiers:"}
:::
:::
::::

# Insights

:::: {.cols}
::: {.col}
## Student projects grew from 24 in 2022 to 48 in 2025


::: {.cell}
::: {.cell-output-display}
![](poster_files/figure-typst/plot-s1-1.svg){width=100%}
:::
:::


::: {.note}
Source: ghedata, table people. Counts refer to projects started, not completed. 2026 is a partial year (to November).
:::

::: {.decision}
**Decision it informs:** how much onboarding and data management support to plan for each semester.
:::
:::

::: {.col}
## Half of the 23 accepted proposals asked for CHF 30,000 or less


::: {.cell}
::: {.cell-output-display}
![](poster_files/figure-typst/plot-p6-1.svg){width=100%}
:::
:::


::: {.note}
Source: ghedata, table proposals. One dot per proposal; budget requested, converted to CHF, on a log scale. 2 proposals without a budget are left out. 2026 is a partial year (to November).
:::

::: {.decision}
**Decision it informs:** which calls to apply for. Only 2 of the 26 decided requests above CHF 200,000 were accepted.
:::
:::
::::

---

## 6 of the 14 people who took training in Git+GitHub or agentic workflows have not made a commit since the workshop


::: {.cell}
::: {.cell-output-display}
![](poster_files/figure-typst/plot-g6-1.svg){width=83%}
:::
:::


::: {.note}
Source: ghedata, table github_commits_by_person, December 2025 to November 2026. One bar per person; workshop exercises are not counted. A participant is a person with commits in a training organisation.
:::

::: {.decision}
**Decision it informs:** whether one workshop is enough. Attendance does not show practice; commits do, so follow-up can go to the people who stopped.
:::

::::: {.panel}
# How to do it in your group

:::: {.steps}
::: {.step title="Get the professor on board"}
It only works if the group lead decides which questions matter and acts on the answers. Agree on a few indicators and the decisions they should inform.
:::

::: {.step title="Automate, then fill the gaps"}
Fetch structured data through APIs with scripts. Keep plain tables of the data that no platform holds, such as supervision and proposals.
:::

::: {.step title="Link with identifiers"}
Use ORCID and DOI. Keep the group's work in GitHub organisations and a Zenodo community, so it can be found and joined.
:::

::: {.step title="Share, with care"}
Name who maintains and who analyses. Publish the code. Clarify what personal data may be shared: here, people are numbered, not named.
:::

::: {.aside}

::: {.cell}
::: {.cell-output-display}
![](poster_files/figure-typst/qr-1.svg){width=100%}
:::
:::


::: {.note}
github.com/Global-Health-Engineering/ghedata
:::
:::
::::
:::::

