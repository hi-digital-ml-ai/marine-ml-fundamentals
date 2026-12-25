# Plan: "Fundamentals of Machine Learning in Marine Science", a 3-day course site

A new Quarto site made from ml-basic: 7 sections, 20 pages. 18 pages are adapted and 2 are new (SVM, XGBoost). R and Python tabs, the simulated coastal survey and the house style all stay.

## Status on 25 December 2026
Steps 1 to 4 are done, in the folder this file came from. **Start at step 5, Day 1**, on a feature branch. `curriculum.md` says page by page what is missing; the site already builds.

The user chose the repo name and has not answered the other questions at the end. The assumptions there are in use, except that Tools stays on Day 1 as in the user's syllabus. Ask about them before Day 1 is finished.

## Moving to the new repo (done)
1. You copy the files from the `feature/readability` branch, which has the newest pages and Python tabs. Leave out `.git`, `_site`, `_videos`, `downloads` and `renv/library`.
2. Save this plan there as `.claude/plan.md`, and start the new session with "Read `.claude/plan.md` and do step 3".
3. Rewrite `CLAUDE.md` and `.claude/curriculum.md` for the new course. Add the writing and slide rules from my ml-basic memory, which a new repo does not inherit.
4. Replace the old name and address in `_quarto.yml`, `tools/`, `publish.yml`, `slides/assets/` and the `.Rproj` file. Remove the unused sections and `contributed/`.

## Pages, grouped by day in the sidebar and on the landing page
- **Day 1, 1 Introduction:** Types of learning; Applications in marine science.
- **Day 1, 2 Tools:** R; Python (the two `toolkit/` pages).
- **Day 1, 3 Marine data:** The coastal survey; Kinds of marine data; Exploring and cleaning the data.
- **Day 1, 4 Supervised learning:** Linear regression; Logistic regression; **SVM (new)**.
- **Day 2, 5 Decision trees:** Decision trees; Random forests and boosting; **XGBoost (new)**.
- **Day 2, 6 How algorithms learn:** Loss functions; Finding the parameters; Gradient descent.
- **Day 3, 7 Neural networks:** Neurons, layers and activations; Forward propagation and backpropagation; Training a network; Autoencoders.

## Filling the gaps left by dropped pages
- Kept pages rely on ideas taught in dropped ones. Each gets a short explanation where it is first needed: test set and RMSE in Tools, splitting by site in Linear regression, scaling in SVM, validation set in Decision trees, PCA in Autoencoders.
- Linear regression now starts from scratch, with the curved version as a short ending. Comparisons with Poisson regression and k-nearest neighbours leave the tree pages.
- **SVM:** presence or absence from temperature and depth; the margin, then a straight against a curved boundary. Needs `kernlab` in R.
- **XGBoost:** what it adds to plain boosting (penalties, missing values, early stopping), with one tuned example. Needs `xgboost` in Python; R has it.
- Fix the points in `issues.md` that concern kept pages and slides.

## Order of work, with your review after each day
5. Day 1 pages, then Day 2, then Day 3. Every edited page has to be run again, because the stored results no longer match it.
6. Seven slide decks, reusing the current slides, with new ones for SVM and XGBoost. Then trim the glossary.
7. Check: full render, every Python tab runs, no links to removed pages, every slide viewed in light and dark. Then publish to GitHub Pages.

## Questions for you
- Repo name: decided on 25 December 2026, `marine-ml-fundamentals`. The organisation, `hi-digital-ml-ai`, is still assumed.
- Day 1 holds 10 of the 20 pages. Should Tools become preparation before the course? I recommend it; otherwise your split stays.
- The existing videos also cover dropped topics. I would link the four closest as optional viewing and make no new ones. Is that right?
- Should participants' contributed pages stay? I assume not.
