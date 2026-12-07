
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
  pretty interval labels with `cut_format()`, generalized lagged differences with `gdiff()`,
  containment tests such as `in.interval.lo()`, and an alternative interface to `assign()` in `export()`.
- Send users on where another package has since covered the ground:
  a deprecated function names its replacement when called, and `?kimisc-deprecated` lists them all.
- Stay cheap to depend on and steady for code that already uses it:
  memoise and plyr are the only imports, and the package is marked stable.

It is explicitly not trying to:

- Acquire a theme.
  Functions land here because they fit nowhere else, and the package has never claimed more than that.
- Re-implement what is now standard elsewhere.
  `coalesce.na()`, `hms.to.seconds()`, `list_to_df()`, `nlist()`, `ofactor()`, `sample.rows()`, `thisfile()`, `tll()` and `vswitch()`, among others,
  are deprecated in favor of dplyr, hms, tibble, forcats, whereami and purrr.
- Keep every deprecated function callable: `vswitch()` is hard-deprecated and raises an error.

## Installation

You can install the development version of kimisc from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("krlmlr/kimisc")
```
