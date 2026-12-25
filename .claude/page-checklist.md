# Page checklist

What the revisions of ml-basic taught about writing a page, for use on every page here.
**Section numbers and page names in the examples below are ml-basic's**, not this
course's; the lesson in each still applies. General rules are in `authoring-guide.md`.

## Rendering and checking

Checking a page: `quarto render <page>`, then a headless Chrome screenshot of
`_site/...` (a static server on port 4321 from `_site/` works). The user reviews
screenshots, so look at the rendered page yourself first.

Rendering: render a changed page **once**, check for "Output created", and check that
the `"hash"` at the top of its `_freeze/.../execute-results/html.json` equals
`md5sum` of the `.qmd`. Rendering a single page always runs every chunk, whatever
`_freeze/` holds, so a second render only repeats the work. Check that no
`chapters/*/*.rmarkdown` intermediate is left behind (stopping a render leaves one).
Any edit to a `.qmd`, even to a heading, changes its `_freeze` file, which is committed
with the page. Heavy pages take minutes, so render in the background.

Keep each page quick to run: a reader who copies the worked example should have its
results in about a minute per tab. If the Python tab is much slower than R, check that
it fits the same model: a `RandomForestRegressor` needs `max_features="sqrt"` and
`min_samples_leaf=5` to match ranger, and `n_jobs=-1` costs more than it saves on the
survey's 800 stations.

## Pages

### Structure

- **The opening says what the reader will learn and why it is worth it**, in a sentence
  or two of real prose. Not a list of the page's ingredients ("X and Y, then Z, with
  one survey and three variables"): the user called that opening boring.
- **General terms first, in general words; the marine example second.** Define a term
  (prediction, supervised learning, a generative model) without stations, abundance or
  any other survey detail. Simple physical variables such as temperature and salinity
  are fine in a definition; survey specifics are not. Then show it on the data.
- **Split a long worked example into headed subsections**, one per term, then one for
  the comparison: *Discriminative model*, *Generative model*, *The two compared*;
  *Classification*, *Regression*. Use `###` headings, not bold run-in paragraphs.
- **One idea per page.** If a page carries two ideas that each need a worked example,
  split it (Types of learning, and Discriminative and generative models, became two
  pages). Order pages so each method is introduced before a later page uses it.
- **Short and concise.** Cut any example or block that does not clearly teach the
  page's point. Removed in section 1: a "simulated coastal survey used throughout this
  section" aside, a "good fit can still predict impossible counts" section, a warning
  box about neural networks, and inference as a third aim (it confused more than it
  helped at that level).
- **One diagram per page, in place of the longest passage.** In section 2 a diagram
  replaced each page's long idea section, numbered list or run of subsections (seven
  kinds of data, the order of checks, three reasons for a missing value, the recipe's
  stages, the three data roles, four kinds of leakage). The prose then keeps only what
  the diagram cannot show and the points readers get wrong.
- **Put a topic where it is used.** Class imbalance moved from *Missing values and
  outliers* to *Splitting the data*, where the stratified split needs it.
- **Cut the page's limits section and warning boxes** down to a sentence, or drop them;
  section 2 had one on nearly every page.
- **Link backwards only to something that is really there.** "The previous page set
  prediction against explanation" failed because the previous page did not visibly do
  so. Name the page and point to the exact idea.
- **Key points is its own section, not a callout.** Inside a callout the heading
  becomes the box's title, so the summary looked like part of the section above it and
  was missing from the table of contents. Every page ends with a real heading and the
  list in a `.key-points` box (styled in `styles.scss`), then optionally *Try it
  yourself*:

  ```markdown
  ## Key points

  ::: {.key-points}
  - ...
  :::
  ```

  Section 1 is converted; convert each later section's pages as part of its revision
  (`perl -0pi -e 's/::: \{\.callout-tip\}\n## Key points\n/## Key points\n\n::: {.key-points}\n/'`
  does it), and commit the changed `_freeze/` files, which store the page text.

- **Run the Python tabs.** Change each ` ```python ` tab to ` ```{python} `, so its
  output shows as the R's does, add `source(here::here("R/python-tabs.R"))` to the
  setup chunk so a DataFrame shows as a table, and include `python-tabs-run.qmd`.
  Fix any tab that fails first (`python/check-snippets.py
  <page>`); a failing `{python}` chunk fails the render. The survey page was the
  first converted; setup is in `workflow.md`, Python for the tabs.
- **Never assign `_` in a Python tab** (`train_rows, _ = next(...)`). reticulate reads
  the chunk's last value from `_`, so every later table on the page prints as plain text
  instead of a table. Name the variable (`test_rows`).
- **Assign a fitted model, even inside a loop** (`fitted = model.fit(...)`, not a bare
  `model.fit(...)`). reticulate prints the last bare expression it ran, and a scikit-learn
  estimator prints as a long block of HTML and CSS.
- **Draw the resamples before building any recipe.** `recipe()` and each `step_*()`
  draw a random ID, so a recipe made between `set.seed()` and `group_mc_cv()` shifts
  the splits. Pages that claim to share splits must create them straight after
  `training(split)`. §5's first two pages had different splits until this was fixed.
- **Reset a sorted or filtered DataFrame's index** (`.reset_index(drop=True)`) before
  showing it. Any index other than 0, 1, 2 ... prints as an extra unnamed column.
- **Give every chunk a Python tab, figures too** (user, 2026-10-19), as a similar
  matplotlib figure (`authoring-guide.md`, Python tabs). A chunk with no honest
  Python equivalent still goes in a `panel-tabset` with a single *R* tab, so every
  chunk looks the same. Python equivalents may need a package R has built in:
  section 3 added statsmodels for the count models.
- **Check a Python figure by eye before rendering.** Run the page's Python with a
  non-interactive backend and save each figure: titles of side-by-side panels
  overlap unless they are short (`mlbasic_theme.py` turns on constrained layout),
  and legends land on the data more often than in ggplot2.
- **A section with no tabs may still need them.** Section 4 had none, as it fits
  models by hand rather than through the pipeline, yet every step had an honest
  numpy, scipy or statsmodels twin, and scikit-learn's defaults gave the tabs
  something to teach: `LogisticRegression` and `PoissonRegressor` carry a ridge
  penalty unless switched off, which hides separation. Three traps there: R's
  `glm()` models a factor's second level (`present` → "no"), so match it or the
  signs flip; scipy's BFGS stops on absolute error's corner (use Nelder-Mead); and
  Python warnings do not reach the rendered page, so say in a comment what warns.

### Wording

- **Titles and headings:** short and declarative, no commas, no "X, grouped by Y".
  Headings can be renamed whenever a better one exists; "Worked example" is fine as a
  section heading when its subsections carry the specific names.
- **A heading says what the section shows,** so the table of contents alone tells the
  story (section 5, 2026-10-02). Name the subject and the result; say what is compared,
  not how many ("Three trees on one input" became "Node size sets how closely a tree
  follows temperature"); no "the X" pointing back at something the heading has not named
  ("The ranking turns over" became "The best fits to their own stations do worst on new
  sites"); no teasers ("A model's report on itself") and no process words ("Reading the
  two ends"). A number is fine when a list of that length follows ("Four kinds of
  leakage"). The fixed labels stay.
- **A term the video stresses is named on a page, in bold and in a heading.** The
  section 5 video promised "the U-shaped error curve", which no page had named, and used
  the lasso, which only two sentences of section 4 had mentioned and no section 5
  heading showed. Underfitting and overfitting now names the curve, and Regularisation's
  headings name ridge regression and the lasso.
- **Say what a vague phrase means.** "The typical size of a prediction error" needed
  spelling out (the RMSE: roughly how far a prediction usually lands from the truth, in
  the outcome's units). "Without driving it" became plain words. If a reader could ask
  "what does that mean?", answer it in the sentence.
- **Use methods the reader already knows** before the course has introduced others:
  "you have fitted a linear regression", not "you have written a GLM". This covers the
  code too. Section 2's demonstrations used random forests, and its scaling page had a
  table of nine methods and a lasso exercise; they became linear regression, a plain
  paragraph ("methods that measure distance need a common scale"), and nothing.
- **Name a worked model by its method**, not its shape: *Linear regression*,
  *Polynomial regression*, *Poisson regression*, *Negative binomial model*, not "The
  straight line", "The curve" or "The Poisson curve". Use the same name in the
  heading, the prose, the plot legend and the model labels in code, on every page
  that fits the model.
- **Explain a metric before its first number.** RMSE and R squared are each given one
  plain sentence on the first page that quotes them. One sentence was not enough for
  RMSE, which every section uses: *Statistical modelling and machine learning* now
  builds it by hand (square, mean, root) from five test stations, compares it with
  predicting the average, and the introduction video gives it two scenes. Later pages
  link there rather than define it again.
- **Make an example show what its heading claims.** The salinity example was headed as
  prediction but was really about a confounder and causality; the page was rewritten
  around that, with *confounder* defined. In section 2, a habitat class assigned from
  the catch was meant to show target leakage, but the user read it as a category that
  did not exist at training time, a different problem. Catch weight, the count again
  in other units, shows target leakage directly: the model is handed the answer.
- **Explain any label the reader did not see being made.** "Shallow, mid-depth and
  deep" groups needed one sentence saying k-means found them and the page named them
  by their average depth.
- **Introduce a method in the section that needs it,** even when a later section
  covers it in full. Section 5 introduced cross-validation by site to choose a
  hyperparameter, and section 7's pages were adjusted to build on it rather than
  introduce it again.
- **Tables show readable term labels.** R's `tidy()` pastes a factor's name onto
  its level (`substrategravel`, `seasonsummer`); rewrite them as `substrate: gravel`
  (`str_replace(term, "^(substrate|season)", "\\1: ")`) and match the Python tab's
  labels to R's.
- **An overview's pointers must be traceable.** "Section 2 pointed here for a model
  that respects what a count is" named no page, and the user could not find it; it
  was cut. Name the page, or drop the sentence if it is not essential.
- **Plot titles must make sense on their own.** "Abundance, never shown to it" was
  unclear; say "k-means did not use abundance" in plain words.
- Few *who, why, how, what* (see `authoring-guide.md`, Voice).

### Data and numbers

- Section 1 uses only temperature, salinity and depth as inputs (abundance or presence
  as the outcome). Section 2 introduces the survey properly; from then on a page may
  use the other variables, but explains each the first time it appears.
- Every dataset is simulated. The `_snippets/simulated-data.qmd` note goes on each page
  that uses the survey; never write numbers that look like real survey results.
- **Never reveal the survey's true effects** (which variables really drive the
  species). Readers find them out by modelling; later pages reveal them when checking
  a model. Section 2 removed a line saying salinity has no real effect.
- **Compute every number in prose with inline R** (`` `r ...` ``) from the page's own
  objects, rather than typing it. Section 2 did this throughout and found three typed
  numbers that disagreed with the page's own tables.
- **Check every number quoted in prose against the rendered output** after each
  render (k-means group depths, percentages, slopes). A changed seed or split silently
  breaks them.
- Commit `_freeze/` with its page.

### Figures

- **Stacked panels need short axis titles.** In a patchwork stack each panel is short,
  so a long y-axis title ("RMSE on new sites (individuals)") runs up past the panel into
  its title. Break it onto two lines with `\n`.
- **Give every RMSE axis its unit**, worded the same on every page:
  "RMSE (individuals)", "RMSE on new sites (individuals)".

## Diagrams

Hand-drawn SVG in the section's `img/`, inside `::: {.diagram}` so it uses the full
content width (see `authoring-guide.md`, Figures). The house style, from the section 1
diagrams (`chapters/01-introduction/img/six-tasks.svg` is a good template to copy):

| Element | Style |
| --- | --- |
| Canvas | `viewBox="-40 -24 1020 H"` (content about 940 wide, a margin on every side), `width="100%"`, `role="img"`, an `aria-label` |
| Text | Source Sans Pro. Title bold 22, card heading bold 22, body 18, small label bold 14 (letter-spaced), note italic 17 |
| Cards | fill `#f4f8fa`, stroke `#1b6a87` 1.6 px, rounded, a 6 px coloured strip along the top |
| Colours | Okabe–Ito: blue `#0072B2`, orange `#E69F00`, green `#009E73`, vermilion `#D55E00`, purple `#CC79A7`; ink `#1f2933`, body `#3d4852`, notes `#55606a`, lines `#8a949c` |

- Leave buffer space around and inside the diagram; the user asked for more than
  once.
- General terms in general words, as for prose: no stations or abundance in a diagram
  that defines a term.
- Render and look: labels must not overlap each other or the axes, and every text line
  must sit inside its card. Convert with `rsvg-convert` for a quick check.
- A good diagram can replace a long comparison in prose (the statistics-and-ML page got
  much shorter around one).
