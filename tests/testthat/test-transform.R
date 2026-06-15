test_that("scale_to_unit maps range to [0, 1]", {
  expect_equal(scale_to_unit(c(10, 20, 30)), c(0, 0.5, 1))
})

test_that("scale_to_unit handles a constant vector", {
  expect_equal(scale_to_unit(c(5, 5, 5)), c(0, 0, 0))
})

test_that("scale_to_unit preserves NA", {
  out <- scale_to_unit(c(0, NA, 10))
  expect_equal(out, c(0, NA, 1))
})
