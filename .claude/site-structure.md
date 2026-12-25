# Site structure

Seven numbered sections in three days, read in order. The sidebar in `_quarto.yml` is the
table of contents: Day, then section, then page. `collapse-level: 2` keeps every section
visible and opens the one being read.

## Category vocabulary

Controlled list. Add a new one only by editing this file, so tags do not fragment
(`random-forest` vs `random-forests` vs `rf`).

| Category | Covers |
| --- | --- |
| `foundations` | What ML is, learning types, prediction vs explanation |
| `marine-data` | Data types specific to marine work: profiles, tracks, surveys, acoustics |
| `data-preparation` | Cleaning, recipes, encoding, scaling, splitting, leakage |
| `eda` | Exploratory analysis and visualisation before modelling |
| `supervised` | Any supervised-learning page (umbrella) |
| `regression` | Continuous responses, linear/polynomial regression |
| `classification` | Categorical responses, logistic regression, support vector machines |
| `trees-ensembles` | Decision trees, random forests, boosting, XGBoost |
| `optimisation` | Loss functions, gradient descent |
| `unsupervised` | Clustering, PCA, dimensionality reduction |
| `neural-networks` | Neurons, layers, backpropagation, deep learning |
| `toolkit` | Orientation in a language or library rather than in a method |

## Files and naming

```
_quarto.yml                 site config and sidebar
index.qmd                   landing page: the three days
glossary.qmd, _glossary.yml every term, A to Z, and the file it is generated from
chapters/index.qmd          listing of the seven sections, filterable by category
chapters/NN-slug/           index.qmd (overview and page cards), one .qmd per page, img/
slides.qmd, slides/         the listing of the decks, and one deck per section
img/video/                  YouTube thumbnails, <video-id>.jpg
data/, R/, python/          datasets, R helpers, Python helpers
tools/                      build scripts, see tools/README.md
downloads/, slides/figures/ generated, git-ignored
_freeze/                    stored results, committed
```

Folders and files are `kebab-case`; section folders are `NN-slug`.

## Page front matter

`title`, `description` (one or two sentences, shown on cards), `categories` (one to three,
from the list above) and `order`.

## Section overviews

Each `chapters/NN-slug/index.qmd` has the same headings: **Overview** (one paragraph),
**Lecture notes** (the slide deck), **Pages in this section** (the cards), **Optional
viewing** (sections 1, 3, 6 and 7: an ml-basic video, with what it covers beyond this
course) and **Further resources**. The card sentences live in the overview's `listing:`,
so a new page needs a line there as well as in the sidebar. Editing a card does not make
the page run again; editing the page does.

## Page layout

The site is full-width: a docked sidebar on the left, wide body, margin TOC.

```yaml
format:
  html:
    page-layout: full
    grid:
      sidebar-width: 300px
      body-width: 1250px
      margin-width: 250px
      gutter-width: 1.6rem
```

`page-layout: full` on its own does **not** widen the body; it still honours the
grid's `body-width`, which defaults to 800px. Both are needed.

The width is for figures, tables and code, not for prose. `styles.scss` keeps
paragraphs, list items and the YAML `description` at a 42rem measure while
letting everything else use the column:

| Element | Width at a 1680px window |
| --- | --- |
| content column | 1116px |
| paragraphs, list items | 714px |
| figures | 1020px (capped at 60rem, centred with their caption) |
| `.diagram` figures | 1116px (full column; SVG diagrams are text, not plots) |
| tables, code blocks | 1116px (full column) |

The `description` is emitted as a `div`, not a `p`, so it needs its own rule or
it runs the whole column.

**Do not set `toc-depth: 2`.** In Quarto 1.9.38 it emits the table of contents as
`<ul class="collapse">` and nothing ever adds `show`, so the TOC renders as a
heading with no entries. `toc-expand` does not fix it. `toc-depth: 3` works, and
is shallow in practice, since pages average 7 `##` and 2 `###` headings, and Quarto
reveals the `###` entries contextually as you scroll.
