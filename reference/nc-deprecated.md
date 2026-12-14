# Smart named vector

`nc()` is deprecated, use
[`tibble::lst()`](https://tibble.tidyverse.org/reference/lst.html)
instead. This function is a wrapper around
[`c()`](https://rdrr.io/r/base/c.html) that assigns names to unnamed
arguments based on the unevaluated expression used in the call.

## Usage

``` r
nc(...)
```

## Arguments

- ...:

  Vector elements, possibly named

## Value

A named vector.

## References

<https://stackoverflow.com/a/5043280/946850>

## See also

[`c()`](https://rdrr.io/r/base/c.html),
[`nlist()`](https://krlmlr.github.io/kimisc/reference/nlist-deprecated.md)

Other deprecated functions:
[`coalesce.na-deprecated`](https://krlmlr.github.io/kimisc/reference/coalesce.na-deprecated.md),
[`df_to_list-deprecated`](https://krlmlr.github.io/kimisc/reference/df_to_list-deprecated.md),
[`export-deprecated`](https://krlmlr.github.io/kimisc/reference/export-deprecated.md),
[`hms.to.seconds-deprecated`](https://krlmlr.github.io/kimisc/reference/hms.to.seconds-deprecated.md),
[`in.interval.lo-deprecated`](https://krlmlr.github.io/kimisc/reference/in.interval.lo-deprecated.md),
[`in.interval.ro-deprecated`](https://krlmlr.github.io/kimisc/reference/in.interval.ro-deprecated.md),
[`kimisc-deprecated`](https://krlmlr.github.io/kimisc/reference/kimisc-deprecated.md),
[`list_to_df-deprecated`](https://krlmlr.github.io/kimisc/reference/list_to_df-deprecated.md),
[`nin.interval.lo-deprecated`](https://krlmlr.github.io/kimisc/reference/nin.interval.lo-deprecated.md),
[`nin.interval.ro-deprecated`](https://krlmlr.github.io/kimisc/reference/nin.interval.ro-deprecated.md),
[`nlist-deprecated`](https://krlmlr.github.io/kimisc/reference/nlist-deprecated.md),
[`ofactor-deprecated`](https://krlmlr.github.io/kimisc/reference/ofactor-deprecated.md),
[`sample.rows-deprecated`](https://krlmlr.github.io/kimisc/reference/sample.rows-deprecated.md),
[`seconds.to.hms-deprecated`](https://krlmlr.github.io/kimisc/reference/seconds.to.hms-deprecated.md),
[`thisfile-deprecated`](https://krlmlr.github.io/kimisc/reference/thisfile-deprecated.md),
[`tll-deprecated`](https://krlmlr.github.io/kimisc/reference/tll-deprecated.md),
[`vswitch-deprecated`](https://krlmlr.github.io/kimisc/reference/vswitch-deprecated.md)

## Author

Hadley Wickham

## Examples

``` r
a <- 1
b <- 2
c <- 3
nc(a, b, d = c)
#> `nc()` is deprecated, use `tibble::lst()` instead.
#> a b d 
#> 1 2 3 
nc(mean(c(a, b, c)))
#> mean(c(a, b, c)) 
#>                2 
```
