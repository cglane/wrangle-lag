# CLAUDE.md

Guidance for working in this repository.

## Project overview

`wranglelag` is an R project structured as an **R package**. The package
layout (`R/`, `tests/`, `DESCRIPTION`, `NAMESPACE`) is the unit of
organization. Treat it as a package, not a loose collection of scripts —
even while it is small.

## Layout

```
R/                   Package source — one concern per file (hello.R, transform.R, plot.R)
tests/testthat/      Tests, one test-<file>.R per R/<file>.R
inst/extdata/        Bundled raw data files (CSV, etc.) shipped with the package
data/                Packaged .rda datasets (created from data-raw/ scripts)
data-raw/            Scripts that generate anything in data/ — kept out of the build
man/                 Generated docs (.Rd) — never edit by hand
output/              Rendered artifacts (plots, reports) — gitignored
run.R                Runnable entry point: renders a sample chart to output/
```

## Common commands

Run from the project root.

```r
devtools::load_all()    # Load all of R/ for interactive use (do this first)
devtools::document()    # Regenerate NAMESPACE + man/ from roxygen2 comments
devtools::test()        # Run the testthat suite
devtools::check()       # Full R CMD check — run before considering work done
```

```bash
Rscript run.R                   # Render output/sample.png from sample data
Rscript -e 'devtools::test()'   # Run tests from the shell
```

## Conventions and best practices

### Code style
- Follow the **tidyverse style guide**: `snake_case` for functions and
  variables, 2-space indent, `<-` for assignment (not `=`), lines ≤ 80
  chars.
- Use `styler::style_pkg()` to auto-format and `lintr::lint_package()` to
  catch style issues.
- Functions should be small and do one thing. Put each related group of
  functions in its own file under `R/`.

### Dependencies
- **Never use `library()` or `require()` inside `R/`.** Declare
  dependencies in `DESCRIPTION` (`Imports:`) and refer to functions as
  `pkg::fn()`, or import them with `@importFrom` roxygen tags.
- `Imports:` = needed at runtime. `Suggests:` = needed only for tests,
  vignettes, or dev tooling (e.g. `testthat`, `devtools`).
- Avoid adding heavy dependencies for a single helper.

### Documentation
- Document every exported function with **roxygen2** comment blocks (`#'`)
  — at minimum `@param`, `@return`, `@examples`, and `@export`.
- `NAMESPACE` and everything in `man/` are generated. Edit the roxygen
  comments and run `devtools::document()`; never hand-edit those files.

### Data
- Raw inputs go in `inst/extdata/` and are read at runtime via
  `system.file("extdata", "<file>", package = "wranglelag")`.
- Processed datasets that ship with the package go in `data/` as `.rda`,
  and the script that produced them lives in `data-raw/` (which is
  `.Rbuildignore`d).
- Don't commit large or sensitive data. Generated `output/` is gitignored.

### Testing
- Use **testthat (edition 3)**. Every file in `R/` should have a matching
  `tests/testthat/test-*.R`.
- Use `skip_if_not_installed("pkg")` for tests that need a `Suggests`
  dependency.
- Tests must be deterministic — set seeds, avoid network/time dependence.
- Add or update tests in the same change as the code; run
  `devtools::test()` before finishing.

### Plotting
- **ggplot2** is the standard viz library here. Plotting functions return
  a `ggplot` object (don't print or save inside them) so callers can
  compose, print, or `ggsave()` as they choose.
- Inside `aes()`, refer to data columns with `.data$column` (or tidy-eval
  `{{ col }}` for bare-name arguments) to avoid R CMD check "no visible
  binding" notes.

## Environment notes
- R is installed on this machine; `ggplot2` is installed in the system
  library.
- There is **no `renv`** lockfile yet — dependencies are global. If
  reproducible, pinned dependencies become important, set up
  `renv::init()`.

## Definition of done
A change is complete when `devtools::document()`, `devtools::test()`, and
`devtools::check()` all pass cleanly (no errors, warnings, or new notes).
