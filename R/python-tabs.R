# Set-up for the Python tabs, which knitr runs through reticulate.
# Pages with Python tabs load this in their setup chunk:
#   source(here::here("R/python-tabs.R"))
# Outside a render (a downloaded script, say) it does nothing.

# Which Python to run, and where the course's helpers are.
#
# Both come from the repo itself, so there is no environment variable to set: the
# Python is the one in .venv/, and python/ goes first on its import path, so
# `from mlbasic_data import ...` finds this repo's copy. A RETICULATE_PYTHON left
# over from another project would win over .venv/, so it is cleared for the render.
local({
  if (!isTRUE(getOption("knitr.in.progress"))) return(invisible())
  venv <- here::here(".venv")
  if (!dir.exists(venv)) {
    stop("The Python tabs need this repo's own Python, in .venv/. ",
         "Create it once, from the repo root:\n",
         "  python3 -m venv .venv\n",
         "  .venv/bin/pip install -r python/requirements.txt", call. = FALSE)
  }
  Sys.unsetenv("RETICULATE_PYTHON")
  reticulate::use_virtualenv(venv, required = TRUE)
  sys <- reticulate::import("sys", convert = FALSE)
  sys$path$insert(0L, here::here("python"))
})

# Tables.
#
# A tibble prints as a table (df-print: kable in _quarto.yml), but reticulate
# prints a pandas DataFrame as plain text. This makes the Python tab match: a
# chunk whose last value is a DataFrame shows it as a Markdown table, through
# pandas' to_markdown() (which needs the Python package tabulate). The default
# 0, 1, 2 ... row index is left out, as a tibble has none; any other index stays.
# Everything else a Python chunk prints is unchanged.
#
# It works by wrapping reticulate's internal eng_python_autoprint(), so check it
# after upgrading reticulate: render a page with a Python table and look.

local({
  if (!isTRUE(getOption("knitr.in.progress")) ||
      !requireNamespace("reticulate", quietly = TRUE)) {
    return(invisible())
  }

  ns <- asNamespace("reticulate")
  original <- get("eng_python_autoprint", envir = ns)
  if (isTRUE(attr(original, "mlbasic"))) return(invisible())   # already wrapped
  engine_context <- get(".engine_context", envir = ns)

  # Longer tables stay as text, which pandas shortens; a table this long does
  # not belong on a page anyway.
  max_rows <- 30

  py_last_value <- get("py_last_value", envir = ns)

  autoprint <- function(captured, options) {
    value <- py_last_value()
    is_frame <- inherits(value, c("pandas.core.frame.DataFrame", "pandas.DataFrame"))
    if (!is_frame || !knitr::is_html_output() ||
        reticulate::py_len(value) > max_rows) {
      return(original(captured, options))
    }
    index <- !inherits(value$index, c("pandas.core.indexes.range.RangeIndex",
                                      "pandas.RangeIndex"))
    table <- reticulate::py_to_r(value$to_markdown(index = index))
    engine_context$pending_plots$push(knitr::asis_output(paste0("\n", table, "\n")))
    ""
  }
  attr(autoprint, "mlbasic") <- TRUE

  unlockBinding("eng_python_autoprint", ns)
  assign("eng_python_autoprint", autoprint, envir = ns)
  lockBinding("eng_python_autoprint", ns)
})

# Three settings for the Python chunks.
#
# knitr numbers a chunk's figures from a counter that it resets after each R
# chunk. reticulate adds the Python figures to the same counter and never resets
# it, so an R figure after a Python one would be saved as fig-name-3.png, not
# fig-name-1.png. Every chunk starts the count afresh, which keeps the R figures'
# file names as they were. The counter is knitr's internal plot_counter(), so
# check the names after upgrading knitr or reticulate.
#
# A matplotlib figure is saved at the page's dpi times fig.retina, as an R figure
# is, but knitr sizes it as though it were 96 dpi, so it would show at about half
# the width of the R figure beside it. Python figures get the full width that the
# stylesheet allows (60rem), which is the width every R figure on the site fills.
#
# reticulate prints the value of every line, as the R console does, so a figure
# chunk would show the values of calls such as ax.set_ylim() between its lines of
# code. A chunk with a fig-cap runs as Jupyter does instead: only the last line's
# value is shown, and that line is plt.show(), which has none. print() still shows.
local({
  if (!isTRUE(getOption("knitr.in.progress"))) return(invisible())
  plot_counter <- get("plot_counter", envir = asNamespace("knitr"))
  knitr::opts_hooks$set(engine = function(options) {
    plot_counter(reset = TRUE)
    if (identical(options$engine, "python")) {
      if (is.null(options$out.width)) options$out.width <- "100%"
      if (!is.null(options$fig.cap) && is.null(options$jupyter_compat)) {
        options$jupyter_compat <- TRUE
      }
    }
    options
  })
})
