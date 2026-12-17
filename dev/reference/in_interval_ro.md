# Checks if values are contained in an interval (open on the right)

This function checks if the values in the `x` parameter are contained in
the interval \[`lo`, `hi`). `NA` values are treated as "not in the
interval".

## Usage

``` r
in_interval_ro(x, lo, hi)
```

## Arguments

- x:

  A vector of values. (Lists will be coerced to a numeric vector.)

- lo:

  Left end of the interval.

- hi:

  Right end of the interval.

## Value

A boolean vector of the same length as `x`.

## See also

[`in_interval_lo()`](https://krlmlr.github.io/kimisc/dev/reference/in_interval_lo.md),
[`nin_interval_lo()`](https://krlmlr.github.io/kimisc/dev/reference/nin_interval_lo.md),
[`nin_interval_ro()`](https://krlmlr.github.io/kimisc/dev/reference/nin_interval_ro.md)

## Examples

``` r
in_interval_ro(c(-1, 0, 1, 2), 0, 1)
#> [1] FALSE  TRUE FALSE FALSE
in_interval_ro(NA, 1, 3)
#> [1] FALSE
```
