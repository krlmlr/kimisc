#' @title Exports to an environment
#' @description `export.list()` is deprecated, use `list2env(arg.list, envir = target.env)` instead.
#'   Rename the list with [stats::setNames()] first where `arg.names` was used, or call [assign()] for each item.
#'   This function is a wrapper around [assign()] that
#'   exports the contents of a named list to an environment.
#'   The variable names in the target environment are constructed from the names of the list items
#'   or taken from a separate argument.
#' @param arg.list list of objects, possibly named.
#' @param arg.names names to use for the items in the target environment.
#'   Use the names of `arg.list` by default.
#' @param target.env The target environment.
#'   Use the global environment by default.
#' @return Invisible `NULL`.
#' @seealso [list2env()], [assign()]
#' @examples
#' export.list(list(newly.created.var = 5))
#' newly.created.var
#' rm(newly.created.var)
#' @export
#' @family deprecated functions
#' @name export.list-deprecated
#' @keywords internal
#' @author Roland
#' @references [https://stackoverflow.com/a/17484932/946850]()
export.list <- function(arg.list, arg.names = names(arg.list),
                        target.env = .GlobalEnv) { # nolint
  deprecate("list2env(arg.list, envir = target.env)", old = "export.list")
  export_impl(arg.list, arg.names, target.env)
}

#' @title Exports to an environment
#' @description `export()` is deprecated, use `rlang::env_bind(target.env, a = a, b = b)` instead.
#'   (Or call [assign()] or [list2env()].)
#'   This function exports variables by their name to another environment.
#' @param ... variables to be exported.
#' @param target.env The target environment.
#'   Use the global environment by default.
#' @return Invisible `NULL`.
#' @seealso [list2env()], [assign()]
#' @examples
#' local({
#'   newly.created.var <- 5
#'   export(newly.created.var)
#' })
#' newly.created.var
#' rm(newly.created.var)
#' @export
#' @family deprecated functions
#' @name export-deprecated
#' @keywords internal
#' @author Roland
#' @references [https://stackoverflow.com/a/17484932/946850]()
export <- function(...,
                   target.env = .GlobalEnv) { # nolint
  deprecate("rlang::env_bind(target.env, a = a, b = b)", old = "export")
  arg.list <- list(...)
  # As before, an argument that does not deparse to a single line is an error.
  arg.names <- vapply(match.call(expand.dots = FALSE)$..., deparse, character(1))
  export_impl(arg.list, arg.names, target.env)
}

export_impl <- function(arg.list, arg.names, target.env) {
  stopifnot(length(arg.list) == length(arg.names))
  for (i in seq_along(arg.names)) {
    assign(arg.names[i], arg.list[[i]], target.env)
  }
  invisible(NULL)
}
