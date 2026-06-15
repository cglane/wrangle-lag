#' Scale a numeric vector to the unit interval
#'
#' Rescales `x` so its minimum maps to 0 and its maximum maps to 1. A
#' constant vector maps to all zeros. `NA` values are ignored when
#' computing the range and are preserved in the output.
#'
#' @param x A numeric vector.
#' @return A numeric vector the same length as `x`, scaled to `[0, 1]`.
#' @examples
#' scale_to_unit(c(10, 20, 30))
#' scale_to_unit(c(5, 5, 5))
#' @export
scale_to_unit <- function(x) {
  stopifnot(is.numeric(x))
  rng <- range(x, na.rm = TRUE)
  span <- rng[2] - rng[1]
  if (span == 0) {
    return(ifelse(is.na(x), NA_real_, 0))
  }
  (x - rng[1]) / span
}
