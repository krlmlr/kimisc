
<!-- README.md and index.md are generated from README.Rmd.
     Edit that file and render it the usual way: rmarkdown::render(), devtools::build_readme(), or the Knit button.
     The cynkratemplate package must be installed; it supplies the output format. -->

# kimisc

<!-- badges: start -->

[![Lifecycle: stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)
[![R-CMD-check](https://github.com/krlmlr/kimisc/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/krlmlr/kimisc/actions/workflows/R-CMD-check.yaml)
[![Codecov test coverage](https://codecov.io/gh/krlmlr/kimisc/graph/badge.svg)](https://app.codecov.io/gh/krlmlr/kimisc/tree/main)
[![CRAN status](https://www.r-pkg.org/badges/version/kimisc)](https://CRAN.R-project.org/package=kimisc)
<!-- badges: end -->

A collection of useful functions not found anywhere else.

## Goals and non-goals

kimisc aims to:

- Collect small helpers that have nowhere else to live.
  That is the whole organizing principle: these functions share an author, not a subject.
- Keep what is still its own, as the package description says:
  pretty interval labels with [`cut_format()`](https://krlmlr.github.io/kimisc/reference/cut_format.html), generalized lagged differences with [`gdiff()`](https://krlmlr.github.io/kimisc/reference/gdiff.html),
  containment tests for half-open intervals with [`in_interval_lo()`](https://krlmlr.github.io/kimisc/reference/in_interval_lo.html) and [`in_interval_ro()`](https://krlmlr.github.io/kimisc/reference/in_interval_ro.html).
- Send users on where another package has since covered the ground:
  a deprecated function names its replacement when called, and `?kimisc-deprecated` lists them all.
- Stay cheap to depend on and steady for code that already uses it:
  memoise and plyr are the only imports, and the package is marked stable.

It is explicitly not trying to:

- Acquire a theme.
  Functions land here because they fit nowhere else, and the package has never claimed more than that.
- Re-implement what is now standard elsewhere.
  [`coalesce.na()`](https://krlmlr.github.io/kimisc/reference/coalesce.na-deprecated.html), [`export()`](https://krlmlr.github.io/kimisc/reference/export-deprecated.html), [`hms.to.seconds()`](https://krlmlr.github.io/kimisc/reference/hms.to.seconds-deprecated.html), [`list_to_df()`](https://krlmlr.github.io/kimisc/reference/list_to_df-deprecated.html), [`nlist()`](https://krlmlr.github.io/kimisc/reference/nlist-deprecated.html), [`ofactor()`](https://krlmlr.github.io/kimisc/reference/ofactor-deprecated.html), [`sample.rows()`](https://krlmlr.github.io/kimisc/reference/sample.rows-deprecated.html), [`thisfile()`](https://krlmlr.github.io/kimisc/reference/thisfile-deprecated.html), [`tll()`](https://krlmlr.github.io/kimisc/reference/tll-deprecated.html) and [`vswitch()`](https://krlmlr.github.io/kimisc/reference/vswitch-deprecated.html), among others,
  are deprecated in favor of base R, dplyr, hms, tibble, forcats, whereami, purrr and rlang.
- Keep every deprecated function callable: [`vswitch()`](https://krlmlr.github.io/kimisc/reference/vswitch-deprecated.html) is hard-deprecated and raises an error.

## Installation

You can install the development version of kimisc from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("krlmlr/kimisc")
```
