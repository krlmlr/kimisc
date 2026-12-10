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
[`nlist()`](http://krlmlr.github.io/kimisc/dev/reference/nlist-deprecated.md)

Other deprecated functions:
[`coalesce.na-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/coalesce.na-deprecated.md),
[`df_to_list-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/df_to_list-deprecated.md),
[`export-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/export-deprecated.md),
[`export.list-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/export.list-deprecated.md),
[`hms.to.seconds-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/hms.to.seconds-deprecated.md),
[`in.interval.lo-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/in.interval.lo-deprecated.md),
[`in.interval.ro-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/in.interval.ro-deprecated.md),
[`kimisc-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/kimisc-deprecated.md),
[`list_to_df-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/list_to_df-deprecated.md),
[`nin.interval.lo-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/nin.interval.lo-deprecated.md),
[`nin.interval.ro-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/nin.interval.ro-deprecated.md),
[`nlist-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/nlist-deprecated.md),
[`ofactor-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/ofactor-deprecated.md),
[`sample.rows-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/sample.rows-deprecated.md),
[`seconds.to.hms-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/seconds.to.hms-deprecated.md),
[`thisfile-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/thisfile-deprecated.md),
[`tll-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/tll-deprecated.md),
[`vswitch-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/vswitch-deprecated.md)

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
