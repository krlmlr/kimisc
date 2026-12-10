<!-- NEWS.md is maintained by https://fledge.cynkra.com, contributors should not edit this file -->

# kimisc 1.1.0

## Features

- New `in_interval_lo()`, `in_interval_ro()`, `nin_interval_lo()` and `nin_interval_ro()` test whether values lie inside or outside of a half-open interval.
  They behave like the dotted variants, which they replace (#111).

  ```r
  in_interval_lo(c(0, 0.5, 1), 0, 1)
  #> [1] FALSE  TRUE  TRUE
  in_interval_ro(c(0, 0.5, 1), 0, 1)
  #> [1]  TRUE  TRUE FALSE
  ```

## Deprecations

- `in.interval.lo()`, `in.interval.ro()`, `nin.interval.lo()` and `nin.interval.ro()` are deprecated in favor of `in_interval_lo()`, `in_interval_ro()`, `nin_interval_lo()` and `nin_interval_ro()` (#111).
- `export()` and `export.list()` are deprecated in favor of `rlang::env_bind()` and `list2env()` (#113).
- Deprecated functions name current replacements, in their message and at the top of their help page:
  `vswitch()` points to `dplyr::recode_values()`, `tll()` to `purrr::list_transpose()`, `sample.rows()` to `dplyr::slice_sample()`, and `seconds.to.hms()` to `format(hms::hms(floor(x)))` (#109).

## Bug fixes

- `export(a, target.env = env)` works instead of failing with an error whenever `target.env` is given (#113).
- The deprecation message names the deprecated function also when it is called through `lapply()` or `do.call()`, and no longer doubles the parentheses after the replacement (#109).

## Documentation

- The help page of `cut_format()` points to the santoku package as a more complete tool for cutting with formatted labels (#110).
- The README states the goals and non-goals of the package (#87).


# kimisc 1.0.1 (2025-11-28)

## Chore

- Remove pryr dependency, hard-deprecate `vswitch()` (#37, #38).

## Documentation

- Update `thisfile()` deprecation to point to the whereami package (#10, #41).


# kimisc 1.0.0 (2024-11-30)

## Chore

- Upkeep (#14, #16).

- Relicense as MIT (#14, #16).


# kimisc 0.4 (2017-12-17)

- Deprecate functions with better alternatives found elsewhere:
    - `coalesce.na()`: `dplyr::coalesce()`
    - `hms.to.seconds()` and `seconds.to.hms()`: the hms package
    - `list.to.df()`, `df.to.list()`, `nlist()` and `nc()`: the tibble package
    - `ofactor()`: `forcats::fct_inorder()`
    - `sample.data.frame()`: `dplyr::sample_n()`
    - `thisfile()` and others: the rprojroot package
    - `tll()`: `purrr::transpose()`
    - `vswitch()`: `dplyr::recode()`
- Unexported `setMissingNames()`
- Remove call to `test_examples()` in tests (#12, @jimhester).


# kimisc 0.3 (2016-02-12)

- New `cut_format()` with ability to tweak label formatting, and more sensible defaults (#9).
    - With examples.
    - Throws an error if `breaks` is an atomic value.
- New `list_to_df()` and `df_to_list()`.
- New vectorized switch function `vswitch`.
- Export all helper functions used by `thisfile()`.
- `gdiff()` does not attempt to maintain class information, the called function is supposed to do this.
- `gdiff()` accepts a factor as input.
- Determine knitr input via `knitr::current_input()` (#6).
- Use AppVeyor (checks on Windows), Coveralls (coverage analysis) and lintr (static code analysis).
- Fix CRAN checks.


# kimisc 0.2-1 (2014-04-02)

- Function `ofactor` now uses `...` instead of explicit argument list (making it
  compatible to R 2.15.3 and future versions of R), and accepts `levels`
  argument (works like `factor` then)

# kimisc 0.2 (2014-03-20)

- Cleanup for CRAN release

Version 0.1.7
===

- New function `thisfile`: Returns a guess for the path of the currently
  executed script

- Removed all dependencies to Rcpp

Version 0.1.6
===

- Removed useless Rcpp "Hello World" code

- New function `ofactor`: Creates a factor that maintains the order of levels
  in the data

Version 0.1.5
===

- Remove functions `tc` and `tlist`, they're now part of the sweetnR package

- New function `tll`: Transposes a list of lists

Version 0.1.4
===

- Added functions:
    - `sample.rows`
    - `hms.to.seconds` and `seconds.to.hms`
    - `in_interval`
    - `nlist`
    - `coalesce.na`
    - `export`
