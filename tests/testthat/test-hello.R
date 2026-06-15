test_that("hello greets the given name", {
  expect_equal(hello("world"), "Hello, world!")
  expect_equal(hello("Charles"), "Hello, Charles!")
})

test_that("hello rejects bad input", {
  expect_error(hello(1))
  expect_error(hello(c("a", "b")))
})
