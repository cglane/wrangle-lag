#!/usr/bin/env Rscript
# Runnable entry point: render a sample bar chart to output/.
# Run with: Rscript run.R

devtools::load_all(quiet = TRUE)

df <- data.frame(
  group = c("a", "b", "c", "d"),
  value = c(3, 7, 2, 5)
)

p <- bar_chart(df, group, value)

dir.create("output", showWarnings = FALSE)
ggplot2::ggsave("output/sample.png", p, width = 6, height = 4, dpi = 150)
message("Wrote output/sample.png")
