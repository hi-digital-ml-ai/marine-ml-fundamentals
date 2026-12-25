# marine-ml-fundamentals: Fundamentals of Machine Learning in Marine Science

Website for a **three-day course**, built with **Quarto + R**, explaining the basics of
machine learning in **plain English** with examples in R and Python and plenty of figures.
Seven sections, adapted from the longer course
[ml-basic](https://github.com/hi-digital-ml-ai/ml-basic).

Audience: marine researchers with mixed backgrounds (ecology, oceanography, fisheries,
genomics) who are motivated and numerate, but new to machine learning.

**Work in progress: read `.claude/plan.md` first.** It says which step is next.

## Layout

```
_quarto.yml          site config; sidebar by day, section and page
index.qmd            landing page
chapters/NN-slug/    one folder per section: index.qmd, one .qmd per page, img/
slides.qmd, slides/  the Slides page, and one reveal.js deck per section
data/ R/ python/     simulated datasets and shared helpers
tools/               build scripts: downloadable code, slide plots, glossary
_freeze/             stored results, committed; the GitHub build runs no R or Python
```

## Commands

```bash
quarto preview                 # local site with live reload
quarto render                  # full build into _site/
quarto render chapters/05-decision-trees/decision-trees.qmd
Rscript -e 'renv::restore()'   # sync R packages
python3 -m venv .venv && .venv/bin/pip install -r python/requirements.txt  # once per clone
Rscript -e 'renv::snapshot()'  # after adding a package
python3 python/check-snippets.py  # run every Python tab
```

## Conventions

- **Plain English first.** The idea and its marine meaning come before any equation.
  Equations are optional depth.
- **Machine learning, not statistics.** Lead with prediction and new data; keep standard
  errors, p-values and likelihoods to what a lesson needs.
- **Readers know** the mean, median, standard deviation and variance. Every other term gets
  one plain sentence at first use, written for a first-year university student.
- **Each section brings new concepts.** Teach an idea once, then link. No repeated splits,
  cross-validation or score ranges; one held-out test set per example, one method per idea.
- **Small worked examples:** one to three parts, all on the page's own topic, running in
  about a minute per tab. Cut a slow example down rather than caching it.
- **Section 1 uses only** temperature, salinity and depth as inputs, with abundance or
  presence as the outcome.
- **British spelling:** modelling, generalisation, centre.
- **No em dashes.** Use a comma, colon, semicolon, full stop or brackets. En dashes only for
  numeric ranges and coupled-noun compounds. Slides use neither.
- **Go easy on who, why, how and what** in prose. **Headings are declarative** and say what
  the section shows; no questions.
- **Every visible R chunk has a Python tab**, figures included (a similar matplotlib figure,
  not a copy), in a `panel-tabset`. The two Tools pages are single-language.
- **Every page** has YAML `title`, `description`, `categories` (from the list in
  `.claude/site-structure.md`), and ends with *Key points*.
- **No environment variables** for set-up. The repo finds its own Python and helpers
  (`R/python-tabs.R`).
- **The survey is simulated.** Say so on every page that uses it, and never invent numbers
  that look like real results. Numbers in prose come from the page's own results.
- Files and folders are `kebab-case`; section folders are `NN-slug`.

## Branching

gitflow: `main` (published site), `develop` (integration), `feature/*`, `release/*`,
`hotfix/*`. Never commit directly to `main`. Do not commit or push unless asked.

## Detail docs in `.claude/`

- `plan.md`: the steps, their status and the open questions
- `curriculum.md`: pages, where each idea is taught, the two new pages, links to fix
- `issues.md`: the user's notes on pages and slides carried over from ml-basic
- `authoring-guide.md`: writing, code and figure style
- `page-checklist.md`: lessons from revising ml-basic, and how to check a page
- `site-structure.md`: files, categories, overviews, page layout
- `slides.md`: rules for the decks, their anatomy, checking one
- `workflow.md`: Python and R set-up, stored results, branching, publishing
