#' Plot values as a bar chart
#'
#' Builds a simple bar chart from a data frame. Returns the `ggplot`
#' object without printing or saving it, so callers can compose, print,
#' or `ggsave()` as they choose.
#'
#' @param data A data frame.
#' @param x Bare column name for the categorical axis.
#' @param y Bare column name for the numeric height.
#' @return A `ggplot` object.
#' @examples
#' df <- data.frame(group = c("a", "b", "c"), value = c(3, 1, 2))
#' bar_chart(df, group, value)
#' @importFrom ggplot2 ggplot aes geom_col
#' @export
bar_chart <- function(data, x, y) {
  ggplot2::ggplot(
    data,
    ggplot2::aes(x = {{ x }}, y = {{ y }})
  ) +
    ggplot2::geom_col()
}
