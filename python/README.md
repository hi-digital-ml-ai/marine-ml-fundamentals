# Python tabs

Every code chunk on a chapter page has an R tab and a Python tab, figures included.
The Python tabs run as `{python}` chunks that knitr hands to Python through
`reticulate`, so they show their own output and draw their own figures with
matplotlib; they import `mlbasic_data.py` and `mlbasic_theme.py` from here (setup in
`.claude/workflow.md`). What lives here is the **Python half of the code tabsets**:
the scikit-learn translation of each tidymodels step, so a reader who works in Python
can follow the course without mentally porting every example.

```
mlbasic_data.py      loaders mirroring R/data.R, same files and cleaning
mlbasic_theme.py     the matplotlib style, matching R/theme.R
check-snippets.py    runs every Python snippet in the site
requirements.txt     what the snippets need (and what renders the revised pages' Python tabs)
```

## Why it is real code

Code that is displayed but never run rots quietly. So it is run:

```bash
python3 -m venv .venv && .venv/bin/pip install -r python/requirements.txt   # once
python3 python/check-snippets.py
```

`chapters/02-tools/python-with-scikit-learn.qmd` is the orientation page those tabs assume: the
whole pipeline once through, then the defaults that differ between the two libraries.
It is checked like any other page.

The checker pulls the ```` ```python ```` blocks and ```` ```{python} ```` chunks out of each page in order, joins
them into one program, since the snippets on a page are cumulative exactly as the R
chunks are, and executes it. A page that throws is a failure; a page that only
warns prints the warning, because a convergence warning means the snippet is
teaching something slightly wrong.

Run it after editing any Python tab, and after a scikit-learn upgrade.

## What the numbers do

They differ from the R output, and the note on each page says so. R and Python
draw their random splits from different generators, so `random_state=123` is not
`set.seed(123)` and the fold boundaries are not in the same places. Conclusions
match; third decimal places do not. Nothing here is presented as the result on
the page; the R tab produced those.

## Keeping the two halves honest

- Add a loader here whenever one is added to `R/data.R`, and keep the cleaning
  identical. `load_coastal_survey_clean()` is checked against the R version:
  800 rows, the same missing counts, the same four substrate levels.
- Where scikit-learn's default differs from R's, say so in a comment rather than
  silently matching it. `LogisticRegression` regularises and `glm()` does not;
  `PoissonRegressor` needs scaled inputs where `glm()` does not; `classes_` is
  sorted, so the coefficients describe the opposite class from `glm()`'s.
- Where Python has no equivalent, leave the block R-only rather than inventing
  one. There is no `mgcv`, so the GAM pages use a spline basis and say what that
  costs; `statsmodels` appears only where scikit-learn reports no standard
  errors or intervals.
- A figure's Python tab draws a similar figure, not a copy: the same data and the
  same idea, in matplotlib with `mlbasic_theme.py`. Label the chunk after the R one
  with `-py` in place of the `fig-` prefix (`fig-shapes` becomes `shapes-py`), so it
  is not numbered as a second figure, give it a `fig-cap` and a `fig-alt` that quote
  no numbers, and end it with `plt.show()`, which draws the figure in a downloaded
  script and is where reticulate captures it in a render.
