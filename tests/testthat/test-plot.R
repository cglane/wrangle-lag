test_that("bar_chart returns a ggplot object", {
  skip_if_not_installed("ggplot2")
  df <- data.frame(group = c("a", "b", "c"), value = c(3, 1, 2))
  p <- bar_chart(df, group, value)
  expect_s3_class(p, "ggplot")
})
