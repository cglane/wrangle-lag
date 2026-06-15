#' Say hello
#'
#' A tiny example function that returns a friendly greeting. Useful as a
#' smoke test that the package loads and exports correctly.
#'
#' @param name A length-one character vector naming who to greet.
#' @return A length-one character greeting.
#' @examples
#' hello("world")
#' @export
hello <- function(name = "world") {
  stopifnot(is.character(name), length(name) == 1L)
  paste0("Hello, ", name, "!")
}
