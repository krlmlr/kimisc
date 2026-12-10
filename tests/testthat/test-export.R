test_that("export.list() exports into the target environment", {
  memoise::forget(deprecate)
  env <- new.env()
  suppressMessages(res <- export.list(list(a = 1, b = "x"), target.env = env))
  expect_null(res)
  expect_equal(mget(c("a", "b"), envir = env), list(a = 1, b = "x"))
  suppressMessages(export.list(list(1, 2), c("p", "q"), target.env = env))
  expect_equal(mget(c("p", "q"), envir = env), list(p = 1, q = 2))
})

test_that("export() exports into the target environment", {
  memoise::forget(deprecate)
  env <- new.env()
  a <- 1
  b <- "x"
  suppressMessages(res <- export(a, b, target.env = env))
  expect_null(res)
  expect_equal(mget(c("a", "b"), envir = env), list(a = 1, b = "x"))
})

test_that("export.list() prints only its own deprecation message", {
  memoise::forget(deprecate)
  env <- new.env()
  msgs <- testthat::capture_messages(export.list(list(a = 1), target.env = env))
  expect_equal(
    msgs,
    "`export.list()` is deprecated, use `list2env(arg.list, envir = target.env)` instead.\n"
  )
})

test_that("export() prints only its own deprecation message", {
  memoise::forget(deprecate)
  env <- new.env()
  a <- 1
  msgs <- testthat::capture_messages(export(a, target.env = env))
  expect_equal(
    msgs,
    "`export()` is deprecated, use `rlang::env_bind(target.env, a = a, b = b)` instead.\n"
  )
})

test_that("export() fails for an argument that does not deparse to one line", {
  memoise::forget(deprecate)
  env <- new.env()
  expect_error(
    suppressMessages(export(
      function(x) {
        x + 1
        x + 2
      },
      target.env = env
    ))
  )
  expect_identical(ls(env, all.names = TRUE), character())
})
