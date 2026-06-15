# wranglelag

A small R package scaffold for data wrangling utilities, structured as a
proper R package with tests, roxygen2 documentation, and a reproducible
build.

## Install (dev)

```r
# install.packages("devtools")
devtools::load_all()   # load for interactive use
```

## Usage

```r
library(wranglelag)

hello("world")
#> [1] "Hello, world!"

scale_to_unit(c(10, 20, 30))
#> [1] 0.0 0.5 1.0

df <- data.frame(group = c("a", "b", "c"), value = c(3, 1, 2))
bar_chart(df, group, value)   # returns a ggplot object
```

## Render the sample chart

```bash
Rscript run.R   # writes output/sample.png
```

## Development

```r
devtools::document()   # regenerate NAMESPACE + man/
devtools::test()       # run the testthat suite
devtools::check()      # full R CMD check
```

See [CLAUDE.md](CLAUDE.md) for repository conventions and best practices.
