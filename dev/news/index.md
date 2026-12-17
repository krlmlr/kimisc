# Changelog

## kimisc (development version)

Changes since v1.1.0:
<https://github.com/krlmlr/kimisc/compare/v1.1.0...main>

## kimisc 1.1.0 (2026-12-14)

### Features

- New
  [`in_interval_lo()`](https://krlmlr.github.io/kimisc/dev/reference/in_interval_lo.md),
  [`in_interval_ro()`](https://krlmlr.github.io/kimisc/dev/reference/in_interval_ro.md),
  [`nin_interval_lo()`](https://krlmlr.github.io/kimisc/dev/reference/nin_interval_lo.md)
  and
  [`nin_interval_ro()`](https://krlmlr.github.io/kimisc/dev/reference/nin_interval_ro.md)
  test whether values lie inside or outside of a half-open interval,
  replacing the dotted variants
  ([\#111](https://github.com/krlmlr/kimisc/issues/111)).

  ``` r

  in_interval_lo(c(0, 0.5, 1), 0, 1)
  #> [1] FALSE  TRUE  TRUE
  in_interval_ro(c(0, 0.5, 1), 0, 1)
  #> [1]  TRUE  TRUE FALSE
  ```

### Deprecations

- [`export()`](https://krlmlr.github.io/kimisc/dev/reference/export-deprecated.md)
  is deprecated in favor of
  [`rlang::env_bind()`](https://rlang.r-lib.org/reference/env_bind.html).
  [`export.list()`](https://krlmlr.github.io/kimisc/dev/reference/export.list.md)
  will follow in a later release; until then, new code should use
  [`list2env()`](https://rdrr.io/r/base/list2env.html)
  ([\#113](https://github.com/krlmlr/kimisc/issues/113)).
- Deprecated functions name current replacements, in their message and
  at the top of their help page:
  [`vswitch()`](https://krlmlr.github.io/kimisc/dev/reference/vswitch-deprecated.md)
  points to
  [`dplyr::recode_values()`](https://dplyr.tidyverse.org/reference/recode-and-replace-values.html),
  [`tll()`](https://krlmlr.github.io/kimisc/dev/reference/tll-deprecated.md)
  to
  [`purrr::list_transpose()`](https://purrr.tidyverse.org/reference/list_transpose.html),
  [`sample.rows()`](https://krlmlr.github.io/kimisc/dev/reference/sample.rows-deprecated.md)
  to
  [`dplyr::slice_sample()`](https://dplyr.tidyverse.org/reference/slice.html),
  and
  [`seconds.to.hms()`](https://krlmlr.github.io/kimisc/dev/reference/seconds.to.hms-deprecated.md)
  to `format(hms::hms(floor(x)))`
  ([\#109](https://github.com/krlmlr/kimisc/issues/109)).

### Bug fixes

- `export(a, target.env = env)` works instead of failing with an error
  whenever `target.env` is given
  ([\#113](https://github.com/krlmlr/kimisc/issues/113)).
- The deprecation message names the deprecated function also when it is
  called through [`lapply()`](https://rdrr.io/r/base/lapply.html) or
  [`do.call()`](https://rdrr.io/r/base/do.call.html), and no longer
  doubles the parentheses after the replacement
  ([\#109](https://github.com/krlmlr/kimisc/issues/109)).

### Documentation

- The help page of
  [`cut_format()`](https://krlmlr.github.io/kimisc/dev/reference/cut_format.md)
  points to the santoku package as a more complete tool for cutting with
  formatted labels
  ([\#110](https://github.com/krlmlr/kimisc/issues/110)).
- The README states the goals and non-goals of the package
  ([\#87](https://github.com/krlmlr/kimisc/issues/87)).

## kimisc 1.0.1 (2025-11-28)

### Chore

- Remove pryr dependency, hard-deprecate
  [`vswitch()`](https://krlmlr.github.io/kimisc/dev/reference/vswitch-deprecated.md)
  ([\#37](https://github.com/krlmlr/kimisc/issues/37),
  [\#38](https://github.com/krlmlr/kimisc/issues/38)).

### Documentation

- Update
  [`thisfile()`](https://krlmlr.github.io/kimisc/dev/reference/thisfile-deprecated.md)
  deprecation to point to the whereami package
  ([\#10](https://github.com/krlmlr/kimisc/issues/10),
  [\#41](https://github.com/krlmlr/kimisc/issues/41)).

## kimisc 1.0.0 (2024-11-30)

### Chore

- Upkeep ([\#14](https://github.com/krlmlr/kimisc/issues/14),
  [\#16](https://github.com/krlmlr/kimisc/issues/16)).

- Relicense as MIT ([\#14](https://github.com/krlmlr/kimisc/issues/14),
  [\#16](https://github.com/krlmlr/kimisc/issues/16)).

## kimisc 0.4 (2017-12-17)

- Deprecate functions with better alternatives found elsewhere:
  - [`coalesce.na()`](https://krlmlr.github.io/kimisc/dev/reference/coalesce.na-deprecated.md):
    [`dplyr::coalesce()`](https://dplyr.tidyverse.org/reference/coalesce.html)
  - [`hms.to.seconds()`](https://krlmlr.github.io/kimisc/dev/reference/hms.to.seconds-deprecated.md)
    and
    [`seconds.to.hms()`](https://krlmlr.github.io/kimisc/dev/reference/seconds.to.hms-deprecated.md):
    the hms package
  - `list.to.df()`, `df.to.list()`,
    [`nlist()`](https://krlmlr.github.io/kimisc/dev/reference/nlist-deprecated.md)
    and
    [`nc()`](https://krlmlr.github.io/kimisc/dev/reference/nc-deprecated.md):
    the tibble package
  - [`ofactor()`](https://krlmlr.github.io/kimisc/dev/reference/ofactor-deprecated.md):
    `forcats::fct_inorder()`
  - `sample.data.frame()`:
    [`dplyr::sample_n()`](https://dplyr.tidyverse.org/reference/sample_n.html)
  - [`thisfile()`](https://krlmlr.github.io/kimisc/dev/reference/thisfile-deprecated.md)
    and others: the rprojroot package
  - [`tll()`](https://krlmlr.github.io/kimisc/dev/reference/tll-deprecated.md):
    [`purrr::transpose()`](https://purrr.tidyverse.org/reference/transpose.html)
  - [`vswitch()`](https://krlmlr.github.io/kimisc/dev/reference/vswitch-deprecated.md):
    [`dplyr::recode()`](https://dplyr.tidyverse.org/reference/recode.html)
- Unexported `setMissingNames()`
- Remove call to `test_examples()` in tests
  ([\#12](https://github.com/krlmlr/kimisc/issues/12),
  [@jimhester](https://github.com/jimhester)).

## kimisc 0.3 (2016-02-12)

- New
  [`cut_format()`](https://krlmlr.github.io/kimisc/dev/reference/cut_format.md)
  with ability to tweak label formatting, and more sensible defaults
  ([\#9](https://github.com/krlmlr/kimisc/issues/9)).
  - With examples.
  - Throws an error if `breaks` is an atomic value.
- New
  [`list_to_df()`](https://krlmlr.github.io/kimisc/dev/reference/list_to_df-deprecated.md)
  and
  [`df_to_list()`](https://krlmlr.github.io/kimisc/dev/reference/df_to_list-deprecated.md).
- New vectorized switch function `vswitch`.
- Export all helper functions used by
  [`thisfile()`](https://krlmlr.github.io/kimisc/dev/reference/thisfile-deprecated.md).
- [`gdiff()`](https://krlmlr.github.io/kimisc/dev/reference/gdiff.md)
  does not attempt to maintain class information, the called function is
  supposed to do this.
- [`gdiff()`](https://krlmlr.github.io/kimisc/dev/reference/gdiff.md)
  accepts a factor as input.
- Determine knitr input via
  [`knitr::current_input()`](https://rdrr.io/pkg/knitr/man/current_input.html)
  ([\#6](https://github.com/krlmlr/kimisc/issues/6)).
- Use AppVeyor (checks on Windows), Coveralls (coverage analysis) and
  lintr (static code analysis).
- Fix CRAN checks.

## kimisc 0.2-1 (2014-04-02)

- Function `ofactor` now uses `...` instead of explicit argument list
  (making it compatible to R 2.15.3 and future versions of R), and
  accepts `levels` argument (works like `factor` then)

## kimisc 0.2 (2014-03-20)

- Cleanup for CRAN release

## Version 0.1.7

- New function `thisfile`: Returns a guess for the path of the currently
  executed script

- Removed all dependencies to Rcpp

## Version 0.1.6

- Removed useless Rcpp “Hello World” code

- New function `ofactor`: Creates a factor that maintains the order of
  levels in the data

## Version 0.1.5

- Remove functions `tc` and `tlist`, they’re now part of the sweetnR
  package

- New function `tll`: Transposes a list of lists

## Version 0.1.4

- Added functions:
  - `sample.rows`
  - `hms.to.seconds` and `seconds.to.hms`
  - `in_interval`
  - `nlist`
  - `coalesce.na`
  - `export`
