# Curriculum

The syllabus is the user's. 7 sections, 20 pages, three days.

## Pages

**Day 1**

1. Introduction (`01-introduction`): Types of learning; Applications in marine science
2. Tools (`02-tools`): R with tidymodels; Python with scikit-learn
3. Marine data (`03-marine-data`): The coastal survey; Kinds of marine data; Exploring and
   cleaning the data
4. Supervised learning (`04-supervised-learning`): Linear regression; Logistic regression;
   **Support vector machines (to write)**

**Day 2**

5. Decision trees (`05-decision-trees`): Decision trees; Random forests and boosting;
   **XGBoost (to write)**
6. How machine-learning algorithms learn (`06-how-algorithms-learn`): Loss functions;
   Finding the parameters; Gradient descent

**Day 3**

7. Neural networks (`07-neural-networks`): Neurons, layers and activations; Forward
   propagation and backpropagation; Training a network; Autoencoders

`linear-and-polynomial-regression.qmd` becomes `linear-regression.qmd` when it is rewritten.

## One page teaches each idea

The kept pages lean on ideas that ml-basic taught on pages this course drops. Each now has
a new home, in a few sentences at the point of first use. Other pages name it and link.

- **Training and test set, RMSE, baseline:** the two Tools pages, which already split and
  score. Both languages, since a reader may open only one.
- **Splitting by site, squared term, coefficient, R²:** Linear regression.
- **Scaling (standardising):** Types of learning gives the short version; Support vector
  machines says why distances need it; Gradient descent shows the speed.
- **Validation set, hyperparameter, overfitting:** Decision trees.
- **Bootstrap, boosting's learning rate:** Random forests and boosting.
- **Penalty (regularisation):** XGBoost.
- **Principal component analysis:** Autoencoders, one paragraph and no more.
- **k-nearest neighbours, k-means:** Types of learning, which already explains both.

Keep these gaps small. The course is not to grow back into ml-basic.

## The two new pages

**Support vector machines.** Presence or absence from temperature and depth, so the
boundary can be drawn. Idea: the widest margin between two classes, set by the few
stations nearest the boundary. Then a straight against a curved (radial) boundary on the
same data. R: `svm_linear()` and `svm_rbf()` with `kernlab`; Python: `SVC`. Inputs must be
scaled. An SVM gives a class, not a natural probability, unlike logistic regression.

**XGBoost.** What it adds to plain boosting: penalties on the trees, a built-in route for
missing values (chlorophyll has gaps) and early stopping. One tuned example, scored
against the random forest of the page before on the same held-out sites. R already uses
xgboost as `boost_tree()`'s engine on Random forests and boosting, while that page's Python
tab uses scikit-learn's `GradientBoostingRegressor`; the new page uses `xgboost` in both.

Run a prototype before writing either page, and let the text follow the result.

## Findings to respect

- `nnet` fits with BFGS, not gradient descent, and parsnip maps `epochs` to `maxit`.
  `mlp(engine = "nnet")` has no learning rate.
- parsnip squeezes two-class `nnet` probabilities into 0.269 to 0.731. Use predicted classes
  or ROC AUC, never its probabilities.
- No `torch`, `keras` or `brulee`: the small hand-written networks teach backpropagation
  better, and cost no system dependency.
- A linear autoencoder finds the same plane as PCA; each random start draws other axes in it.
- Never reveal the survey's true effects before a page has modelled them. They are listed in
  `data/README.md`.

## Links that still point to dropped pages

Each must go, or be replaced by the short explanation above, when its page is edited. A
full render prints every one as `Unable to resolve link target`.

- `01-introduction/types-of-learning`: `discriminative-and-generative-models`, `interpreting-patterns`, `prediction-and-explanation`
- `01-introduction/applications-in-marine-science`: `class-imbalance`, `classification-metrics`, `dependent-data`, `interpreting-patterns`, `prediction-and-explanation`, `sampling-and-extrapolation`, `spatial-and-temporal-cv`, `when-a-network-pays-off`
- `02-tools/r-with-tidymodels`: `choosing-a-method`, `cross-validation`, `information-leakage`, `prediction-and-explanation`
- `02-tools/python-with-scikit-learn`: `cross-validation`, `information-leakage`, `prediction-and-explanation`, `regularisation`
- `03-marine-data/the-coastal-survey`: `dependent-data`, `information-leakage`, `prediction-and-explanation`, `spatial-and-temporal-cv`, `splitting-data`
- `03-marine-data/marine-data-types`: `information-leakage`, `prediction-and-explanation`, `scaling-and-encoding`, `splitting-data`
- `03-marine-data/exploring-and-cleaning`: `class-imbalance`, `information-leakage`, `nearest-neighbours`, `scaling-and-encoding`
- `04-supervised-learning/linear-and-polynomial-regression`: `count-regression`, `information-leakage`, `prediction-and-explanation`, `sampling-and-extrapolation`, `splitting-data`
- `04-supervised-learning/logistic-regression`: `class-imbalance`, `count-regression`, `regularisation`, `sampling-and-extrapolation`
- `05-decision-trees/decision-trees`: `count-regression`, `hyperparameter-selection`, `information-leakage`, `nearest-neighbours`, `prediction-and-explanation`, `sampling-and-extrapolation`
- `05-decision-trees/forests-and-boosting`: `choosing-a-method`, `count-regression`, `feature-importance`, `information-leakage`, `partial-effects`, `prediction-and-explanation`, `sampling-and-extrapolation`, `splitting-data`, `uncertainty-and-stability`
- `06-how-algorithms-learn/loss-functions`: `bias-variance`, `count-regression`, `likelihood-and-priors`, `prediction-and-explanation`, `regularisation`
- `06-how-algorithms-learn/parameter-estimation`: `hyperparameter-selection`, `information-leakage`, `nearest-neighbours`, `regularisation`, `reporting-a-model`
- `06-how-algorithms-learn/gradient-descent`: `scaling-and-encoding`
- `07-neural-networks/what-a-network-is`: `feature-importance`, `regularisation`
- `07-neural-networks/training-a-network`: `hyperparameter-selection`, `regularisation`, `scaling-and-encoding`, `uncertainty-and-stability`
- `07-neural-networks/autoencoders`: `dimensionality-reduction`, `principal-component-analysis`

## Glossary

Terms of dropped pages were removed from `_glossary.yml`. Put a term back, pointing at its new
page, when that page explains it. Their sentences are in ml-basic's `_glossary.yml`:
Test set, Training set, RMSE, Baseline, Linear regression, Slope (coefficient), Squared term,
R², Grouped split, Workflow, Standardising, Validation set, Hyperparameter, Overfitting,
Decision tree, Penalty, Principal component analysis.
