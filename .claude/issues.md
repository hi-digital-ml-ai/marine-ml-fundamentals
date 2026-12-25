# Issues carried over from ml-basic

The user's own notes, unedited, for the pages and slides kept here. **Slide numbers are the
old decks'**: slides 7, 8 and 12 of the introduction deck are gone, so those notes no longer
apply, and its old slide 9 is now slide 6. The "Go back" link to the Slides page applies to every deck. Tick each off
in step 5 (pages) or step 6 (slides).

## R with tidymodels

The first and second paragraphs repeat the same explanation for the seven steps. We shoudn't repeat it this way. We can use a list to show the seven steps.

It is a bit difficult to follow the "Changing the method takes one line" section. What does this title mean, actually? Also, insetad of introducting RF in a few sentences, we should add a link to the corresponding page, and says RF often fits a nodel better than liner regression (not this case) for a large and complexed data set.

File: `02-tools/r-with-tidymodels.qmd`

## Python with scikit-learn

I suppose we can drop the "Three pieces of Python syntax carry most of the code". This is not the place where we teach very basic Python syntaxes.

Do we need to install "mlbasic_data"? Also, it is the same for the R page?

What does courses's yes-or-no pages mean as in "Some estimators shrink their coefficients by default. LogisticRegression, used on the course’s yes-or-no pages..."?

What does "Fit the whole Pipeline, never its steps one at a time, so the test set stays out of the preparation" mean in Key poins. It is not clear.

File: `02-tools/python-with-scikit-learn.qmd`

## Slide: Introduction to machine learning in marine science

In slide 5, it says "Ask for six groups and you get six", but the example is 3.

In slide 7, the meaning of the sentence of "A flat slope can mean no effect, or a shape the model cannot draw" is not clear.

In slide 8, we can swap the examples with or without "depth" in the right panel of the figure. We talk about the model without "deapth" first.

In slide 9, what is "Standing in" again?

In slide 12, it is a bit hard to understand the explanation.

This is the same for all slide, but we don't have the "Go back" link to "Slides" page. We have only the link for the corresponding chapter.

File: `slides/01-introduction.qmd`

## Types of learning

In the "k-means groups differ in a species they never saw" section, what does "k-means returns only a number..." mean?

File: `01-introduction/types-of-learning.qmd`

## Slide: Marine data for machine learning

In slide 6, what is "compsitional"? Why do we need log ratios?

In slide 7, some text overflow the boxes.

File: `slides/03-marine-data.qmd`

## The coastal survey

In the table of the "Each row is an observation" section, \(y\) is shown as this is in the cell. Is this intentional? 

A tiny example for Compositional data would be helpful

File: `03-marine-data/the-coastal-survey.qmd`

# Found while setting up (Claude, 25 December 2026)

The newest Python packages warn about two things in the Python tabs. Both still run; fix each
when its page is edited, and re-run `python3 python/check-snippets.py` to confirm.

- pandas 3: `Series.dt.dayofyear` becomes `Series.dt.day_of_year` (section 3).
- scikit-learn 1.10: `LogisticRegression(C=...)` becomes `alpha=1/C`, so `C=np.inf`
  becomes `alpha=0` (code in sections 4 and 7, text or comments in 2, 4 and 6).
