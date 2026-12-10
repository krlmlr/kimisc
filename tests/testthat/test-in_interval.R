test_that("in_interval_lo() is open on the left", {
  expect_equal(in_interval_lo(c(-1, 0, 0.5, 1, 2), 0, 1), c(FALSE, FALSE, TRUE, TRUE, FALSE))
  expect_false(in_interval_lo(NA, 1, 3))
})

test_that("in_interval_ro() is open on the right", {
  expect_equal(in_interval_ro(c(-1, 0, 0.5, 1, 2), 0, 1), c(FALSE, TRUE, TRUE, FALSE, FALSE))
  expect_false(in_interval_ro(NA, 1, 3))
})

test_that("nin_interval_lo() is the complement of in_interval_lo()", {
  x <- c(-1, 0, 0.5, 1, 2, NA)
  expect_equal(nin_interval_lo(x, 0, 1), c(TRUE, TRUE, FALSE, FALSE, TRUE, TRUE))
  expect_equal(nin_interval_lo(x, 0, 1), !in_interval_lo(x, 0, 1))
})

test_that("nin_interval_ro() is the complement of in_interval_ro()", {
  x <- c(-1, 0, 0.5, 1, 2, NA)
  expect_equal(nin_interval_ro(x, 0, 1), c(TRUE, FALSE, FALSE, TRUE, TRUE, TRUE))
  expect_equal(nin_interval_ro(x, 0, 1), !in_interval_ro(x, 0, 1))
})

test_that("new functions do not emit messages", {
  expect_silent(in_interval_lo(1, 0, 2))
  expect_silent(in_interval_ro(1, 0, 2))
  expect_silent(nin_interval_lo(1, 0, 2))
  expect_silent(nin_interval_ro(1, 0, 2))
})

test_that("dotted functions are deprecated and return the same values", {
  x <- c(-1, 0, 0.5, 1, 2, NA)
  for (name in c("in", "nin")) {
    for (side in c("lo", "ro")) {
      memoise::forget(deprecate)
      old <- paste0(name, ".interval.", side)
      new <- get(paste0(name, "_interval_", side))
      expect_message(
        res <- eval(call(old, x, 0, 1)),
        paste0("`", old, "()` is deprecated, use `", name, "_interval_", side, "()` instead."),
        fixed = TRUE
      )
      expect_identical(res, new(x, 0, 1))
    }
  }
})
