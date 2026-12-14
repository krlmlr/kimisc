# Order-preserving factors

`ofactor()` is deprecated, use `forcats::fct_inorder()` instead. The
function `ofactor()` is a convenience wrapper for
[`factor()`](https://rdrr.io/r/base/factor.html) that orders the levels
as they appear in the data if the `levels` argument is not specified.

## Usage

``` r
ofactor(x = character(), ...)
```

## Arguments

- x:

  A vector of data, usually taking a small number of distinct values.

- ...:

  Other arguments passed on to
  [`base::factor()`](https://rdrr.io/r/base/factor.html).

## Value

A factor. See [`base::factor()`](https://rdrr.io/r/base/factor.html) for
details.

## See also

Other deprecated functions:
[`coalesce.na-deprecated`](https://krlmlr.github.io/kimisc/reference/coalesce.na-deprecated.md),
[`df_to_list-deprecated`](https://krlmlr.github.io/kimisc/reference/df_to_list-deprecated.md),
[`export-deprecated`](https://krlmlr.github.io/kimisc/reference/export-deprecated.md),
[`hms.to.seconds-deprecated`](https://krlmlr.github.io/kimisc/reference/hms.to.seconds-deprecated.md),
[`in.interval.lo-deprecated`](https://krlmlr.github.io/kimisc/reference/in.interval.lo-deprecated.md),
[`in.interval.ro-deprecated`](https://krlmlr.github.io/kimisc/reference/in.interval.ro-deprecated.md),
[`kimisc-deprecated`](https://krlmlr.github.io/kimisc/reference/kimisc-deprecated.md),
[`list_to_df-deprecated`](https://krlmlr.github.io/kimisc/reference/list_to_df-deprecated.md),
[`nc-deprecated`](https://krlmlr.github.io/kimisc/reference/nc-deprecated.md),
[`nin.interval.lo-deprecated`](https://krlmlr.github.io/kimisc/reference/nin.interval.lo-deprecated.md),
[`nin.interval.ro-deprecated`](https://krlmlr.github.io/kimisc/reference/nin.interval.ro-deprecated.md),
[`nlist-deprecated`](https://krlmlr.github.io/kimisc/reference/nlist-deprecated.md),
[`sample.rows-deprecated`](https://krlmlr.github.io/kimisc/reference/sample.rows-deprecated.md),
[`seconds.to.hms-deprecated`](https://krlmlr.github.io/kimisc/reference/seconds.to.hms-deprecated.md),
[`thisfile-deprecated`](https://krlmlr.github.io/kimisc/reference/thisfile-deprecated.md),
[`tll-deprecated`](https://krlmlr.github.io/kimisc/reference/tll-deprecated.md),
[`vswitch-deprecated`](https://krlmlr.github.io/kimisc/reference/vswitch-deprecated.md)

## Examples

``` r
ofactor(3:1)
#> `ofactor()` is deprecated, use `forcats::fct_inorder()` instead.
#> [1] 3 2 1
#> Levels: 3 2 1
ofactor(9:12, exclude = 11)
#> [1] 9    10   <NA> 12  
#> Levels: 9 10 12
identical(ofactor(3:1, levels = 1:3), factor(3:1))
#> [1] TRUE
```
