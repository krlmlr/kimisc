#' Convert Numeric to Factor, with custom formatting
#'
#' This is an enhanced version of [base::cut()] that allows a custom formatting to be applied to the values.
#'
#' @details
#' The santoku package offers a more complete tool for cutting with formatted labels.
#' Its function `santoku::chop()` together with the `lbl_*()` label functions,
#' such as `santoku::lbl_intervals()` with its `fmt` argument,
#' covers what `cut_format()` does and more.
#' As of December 2026, santoku is not on CRAN.
#' It can be installed from r-universe:
#' `install.packages("santoku", repos = c("https://hughjonesd.r-universe.dev", getOption("repos")))`.
#'
#' @inheritParams base::cut.default
#' @param breaks  `[numeric]`\cr
#' A vector of two or more unique cut points
#' @param ... Passed to `cut()`
#' @param format_fun `[function(x): character]`\cr
#'   A vectorized function that performs the desired formatting.
#'   Default: [base::format()]
#' @param sep `[character(1)]`\cr
#'   The separator between lower and upper end of the interval.
#'   Default: `", "`
#' @param paren `[character(4)]`\cr
#'   Opening and closing parentheses in two variants.
#'   Default: \code{c("(", "[", ")", "]")}
#' @return
#' A factor, as returned by [base::cut()].
#' With `ordered_result = TRUE`, an ordered factor.
#' Its levels are the formatted interval labels.
#' @seealso [https://stackoverflow.com/q/14456371/946850]()
#'
#' @examples
#' cut_format(runif(10), seq(0, 1, by = 0.25), format_fun = function(x) paste(x * 100, "%"))
#' cut_format(runif(10), seq(0, 1, by = 0.25), paren = c("<", "{", ">", "}"))
#' @export
#' @importFrom utils head tail
cut_format <- function(x, breaks, include.lowest = FALSE, right = TRUE,
                       ordered_result = FALSE, ...,
                       format_fun = format, sep = ", ",
                       paren = c("(", "[", ")", "]")) {
  if (length(breaks) < 2L) {
    stop("Please specify breaks as a numeric vector of length >= 2",
      call. = FALSE
    )
  }

  if (right) {
    ob <- c(include.lowest, rep(FALSE, length(breaks) - 2L))
    cb <- rep(TRUE, length(breaks) - 1L)
  } else {
    ob <- rep(TRUE, length(breaks) - 1L)
    cb <- c(rep(FALSE, length(breaks) - 2L), include.lowest)
  }

  ob <- ifelse(ob, paren[[2L]], paren[[1L]])
  cb <- ifelse(cb, paren[[4L]], paren[[3L]])

  formatted_breaks <- format_fun(breaks)
  labels <- paste0(ob, head(formatted_breaks, -1L), sep, tail(formatted_breaks, -1L), cb)
  cut.default(
    x = x, breaks = breaks, labels = labels, include.lowest = include.lowest,
    right = right, ordered_result = ordered_result, ...
  )
}
