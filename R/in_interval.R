#' @title Checks if values are outside of an interval (open on the right)
#' @description This function checks if the values in the `x` parameter are not contained in the interval [`lo`, `hi`).
#'   `NA` values are treated as "not in the interval".
#' @param x A vector of values.
#'   (Lists will be coerced to a numeric vector.)
#' @param lo Left end of the interval.
#' @param hi Right end of the interval.
#' @return A boolean vector of the same length as `x`.
#' @seealso [in_interval_lo()], [in_interval_ro()], [nin_interval_lo()]
#' @examples
#' nin_interval_ro(c(-1, 0, 1, 2), 0, 1)
#' nin_interval_ro(NA, 1, 3)
#' @export
nin_interval_ro <- function(x, lo, hi) is.na(.bincode(x, c(lo, hi), right = FALSE))

#' @title Checks if values are contained in an interval (open on the right)
#' @description This function checks if the values in the `x` parameter are contained in the interval [`lo`, `hi`).
#'   `NA` values are treated as "not in the interval".
#' @param x A vector of values.
#'   (Lists will be coerced to a numeric vector.)
#' @param lo Left end of the interval.
#' @param hi Right end of the interval.
#' @return A boolean vector of the same length as `x`.
#' @seealso [in_interval_lo()], [nin_interval_lo()], [nin_interval_ro()]
#' @examples
#' in_interval_ro(c(-1, 0, 1, 2), 0, 1)
#' in_interval_ro(NA, 1, 3)
#' @export
in_interval_ro <- function(x, lo, hi) !nin_interval_ro(x, lo, hi)

#' @title Checks if values are outside of an interval (open on the left)
#' @description This function checks if the values in the `x` parameter are not contained in the interval (`lo`, `hi`].
#'   `NA` values are treated as "not in the interval".
#' @param x A vector of values.
#'   (Lists will be coerced to a numeric vector.)
#' @param lo Left end of the interval.
#' @param hi Right end of the interval.
#' @return A boolean vector of the same length as `x`.
#' @seealso [in_interval_lo()], [in_interval_ro()], [nin_interval_ro()]
#' @examples
#' nin_interval_lo(c(-1, 0, 1, 2), 0, 1)
#' nin_interval_lo(NA, 1, 3)
#' @export
nin_interval_lo <- function(x, lo, hi) is.na(.bincode(x, c(lo, hi), right = TRUE))

#' @title Checks if values are contained in an interval (open on the left)
#' @description This function checks if the values in the `x` parameter are contained in the interval (`lo`, `hi`].
#'   `NA` values are treated as "not in the interval".
#' @param x A vector of values.
#'   (Lists will be coerced to a numeric vector.)
#' @param lo Left end of the interval.
#' @param hi Right end of the interval.
#' @return A boolean vector of the same length as `x`.
#' @seealso [in_interval_ro()], [nin_interval_lo()], [nin_interval_ro()]
#' @examples
#' in_interval_lo(c(-1, 0, 1, 2), 0, 1)
#' in_interval_lo(NA, 1, 3)
#' @export
in_interval_lo <- function(x, lo, hi) !nin_interval_lo(x, lo, hi)

#' @title Checks if values are contained in an interval (open on the left)
#' @description `in.interval.lo()` is deprecated, use [in_interval_lo()] instead.
#' @inheritParams in_interval_lo
#' @return See [in_interval_lo()].
#' @export
#' @family deprecated functions
#' @name in.interval.lo-deprecated
#' @keywords internal
in.interval.lo <- function(x, lo, hi) {
  deprecate("in_interval_lo", old = "in.interval.lo")
  in_interval_lo(x, lo, hi)
}

#' @title Checks if values are contained in an interval (open on the right)
#' @description `in.interval.ro()` is deprecated, use [in_interval_ro()] instead.
#' @inheritParams in_interval_ro
#' @return See [in_interval_ro()].
#' @export
#' @family deprecated functions
#' @name in.interval.ro-deprecated
#' @keywords internal
in.interval.ro <- function(x, lo, hi) {
  deprecate("in_interval_ro", old = "in.interval.ro")
  in_interval_ro(x, lo, hi)
}

#' @title Checks if values are outside of an interval (open on the left)
#' @description `nin.interval.lo()` is deprecated, use [nin_interval_lo()] instead.
#' @inheritParams nin_interval_lo
#' @return See [nin_interval_lo()].
#' @export
#' @family deprecated functions
#' @name nin.interval.lo-deprecated
#' @keywords internal
nin.interval.lo <- function(x, lo, hi) {
  deprecate("nin_interval_lo", old = "nin.interval.lo")
  nin_interval_lo(x, lo, hi)
}

#' @title Checks if values are outside of an interval (open on the right)
#' @description `nin.interval.ro()` is deprecated, use [nin_interval_ro()] instead.
#' @inheritParams nin_interval_ro
#' @return See [nin_interval_ro()].
#' @export
#' @family deprecated functions
#' @name nin.interval.ro-deprecated
#' @keywords internal
nin.interval.ro <- function(x, lo, hi) {
  deprecate("nin_interval_ro", old = "nin.interval.ro")
  nin_interval_ro(x, lo, hi)
}
