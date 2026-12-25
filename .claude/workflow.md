# Workflow

## Local development

```bash
quarto preview                 # live-reloading site at localhost:4200-ish
quarto render                  # full build into _site/
quarto render chapters/05-decision-trees/decision-trees.qmd   # one page
```

The site is developed entirely locally. `_site/` is build output and is **not**
committed.

`quarto render` runs `tools/extract-code.py` first, which pulls the R and Python out
of every page into `downloads/` as runnable scripts plus `marine-ml-fundamentals-code.zip`, and
`tools/code-downloads.lua` puts the download links on each page. `downloads/` is
generated and git-ignored; see `tools/README.md`. It then runs
`tools/slide-figures.py`, which copies the plots the slide decks show from `_freeze/`
into `slides/figures/`, also git-ignored (see `.claude/slides.md`). To refresh the
downloads without a full build:

```bash
tools/extract-code.py
```

### Python for the tabs

The Python tabs run as `{python}` chunks, through `reticulate`, in the repo's own Python.
Make it once per clone, from the repo root:

```bash
python3 -m venv .venv
.venv/bin/pip install -r python/requirements.txt
```

There are no environment variables to set (user, 2026-12-25: they are easy to forget).
`R/python-tabs.R` picks `.venv/` and puts `python/` on the import path, and stops with
these two commands if `.venv/` is missing. `.venv/` is git-ignored. After adding a package
to `python/requirements.txt`, run the second command again.

`R/python-tabs.R` shows a chunk's final pandas DataFrame as a table, through
`to_markdown()` (so `tabulate` must be installed). It wraps reticulate's internal
`eng_python_autoprint()`, so after upgrading reticulate render a page with a Python
table and check it still shows as a table.

CI and anyone rendering only other pages need nothing: the Python output is stored in
`_freeze/` like the R output, so commit the freeze with the page.

## R environment

`renv.lock` came from ml-basic and still lists packages only its dropped sections used
(`sf`, `spatialsample`, `DALEX`, `vip` and others). It does **not** list `kernlab`, which
the support vector machine page needs. Restore first, install `kernlab`, then snapshot.
The renv cache on the same laptop makes the restore quick.


`renv` pins package versions so every author renders the same results. The project
library lives in `renv/library/` (git-ignored); `renv.lock` is the record and **is**
committed.

```bash
Rscript -e 'renv::restore()'    # after cloning, or when renv.lock changes
Rscript -e 'renv::status()'     # is the library in sync with the lockfile?
Rscript -e 'renv::install("pkg")' && Rscript -e 'renv::snapshot()'
```

Commit `renv.lock` in the same commit as the page that needs the new package.

`snapshot.type` is set to `"all"`, so the lockfile records the whole project library
rather than only packages renv can find `library()` calls for. Packages here are
installed ahead of the pages that use them, and the default implicit snapshotter
would drop almost all of them.

`.Rprofile` points R at Posit Package Manager's prebuilt binaries on Ubuntu and at
CRAN everywhere else. That is an install-speed choice only, since the lockfile pins
versions either way, but it is the difference between a two-minute install and an
hour of compilation. On a non-Ubuntu Linux machine it falls back to CRAN source
packages, so expect a slow first `renv::restore()`.

### System dependencies

`sf` needs GDAL, GEOS and PROJ, which are present on this machine (`gdal-config`,
`geos-config`, `proj`). A new machine needs them installed at the OS level first.

`kknn` (k-nearest neighbours) is deliberately **not** installed: it pulls in `igraph`,
whose binary needs `libglpk.so.40`, a system library that is not present and needs
root to install. If a page ever fits
k-NN through parsnip, `libglpk40` has to be installed first.

### renv rolls back everything on one failure

renv installs transactionally. One package failing at the end, such as `vip` failing to
download after 205 others had installed, discards the entire batch and leaves the
library as it was. The log reads "Successfully installed 205 packages" immediately
before the rollback, which is misleading: check the library, not the log.

When a large install fails on one package, install the troublesome package
separately first, then re-run the batch. The renv cache makes the second run take
seconds.

### Known install failure: gridExtra and rlang

A fresh install of the full set can die with:

```
Error: error testing if 'gridExtra' can be loaded
  there is no package called 'rlang'
```

`gridExtra` 2.3.1 declares `Imports: gtable, grid, grDevices, graphics, utils` in the
repository metadata, but at load time it needs `rlang` (through `gtable`). renv builds
its install order from that metadata, so it can load-test `gridExtra` before `rlang`
exists, and the whole transaction rolls back, leaving an empty library, which makes
it look worse than it is. Serialising installs does not help; the ordering is wrong,
not raced.

Fix: install the infrastructure first, then everything else.

```r
renv::install(c("rlang", "cli", "glue", "lifecycle", "vctrs", "gtable"))
renv::restore()   # or renv::install(<the rest>)
```

## Freeze

`_quarto.yml` sets:

```yaml
execute:
  freeze: auto
```

Rendered R results are cached in `_freeze/`, **which is committed**. Consequences:

- A page re-executes only when its source changes, so full builds stay fast.
- CI can render the site with Quarto alone: no R, no package installs, no
  multi-minute model fits on every push.
- If a page's output looks stale after changing a helper in `R/`, delete that page's
  folder under `_freeze/` and re-render.
- Commit `_freeze/` changes together with the page that produced them.

## Branching (gitflow)

| Branch | Role |
| --- | --- |
| `main` | What is published. Only receives merges from `release/*` and `hotfix/*`. |
| `develop` | Integration branch; day-to-day work merges here. |
| `feature/*` | One day, section or page. Branch from `develop`. |
| `release/*` | Stabilise a batch of sections before publishing. |
| `hotfix/*` | Fix on top of `main` (broken build, wrong result, data permission problem). |

Naming: `feature/day-1-pages`, `feature/svm`, `release/v0.1.0`, `hotfix/broken-freeze`.

Never commit directly to `main`. Commit and push only when asked.

## Publishing to GitHub Pages

`.github/workflows/publish.yml` builds and publishes the site on every push to `main`. In
the GitHub repo settings, set Pages, source "GitHub Actions", once.

- The workflow installs Quarto only, the version the laptop uses, and no R or Python. It
  works because `_freeze/` is committed: a page whose stored results are missing or out of
  date fails there, so render it locally and commit its `_freeze/` folder with it.
- `site-url` in `_quarto.yml` and `SITE_URL` in `tools/extract-code.py` carry the address.
  Both assume `hi-digital-ml-ai/marine-ml-fundamentals`.
- GitHub Pages, not Cloudflare: the institute's network blocks all of `*.pages.dev`.
- A public repo makes everything in its history public.

## Before pushing

`quarto render` must finish with no errors and no `Unable to resolve link target`. Check
that every new page is in the sidebar and in its section's listing, and that every figure
has a caption and alt text.
