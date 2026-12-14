# Converts a time value given as number of seconds since midnight to the H:M:S format

`seconds.to.hms()` is deprecated, use `format(hms::hms(floor(x)))`
instead. This function is very similar to `strftime` with the `%X`
conversion specification. Hour values larger than 24 are permitted.
Fractions will be rounded down to the next integer. Non-numeric values
are coerced to `NA` with a warning.

## Usage

``` r
seconds.to.hms(x)
```

## Arguments

- x:

  A (vector of) numbers.

## Value

A (vector of) character values of the same length as `x`.

## See also

[`base::strftime()`](https://rdrr.io/r/base/strptime.html)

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
[`ofactor-deprecated`](https://krlmlr.github.io/kimisc/reference/ofactor-deprecated.md),
[`sample.rows-deprecated`](https://krlmlr.github.io/kimisc/reference/sample.rows-deprecated.md),
[`thisfile-deprecated`](https://krlmlr.github.io/kimisc/reference/thisfile-deprecated.md),
[`tll-deprecated`](https://krlmlr.github.io/kimisc/reference/tll-deprecated.md),
[`vswitch-deprecated`](https://krlmlr.github.io/kimisc/reference/vswitch-deprecated.md)

## Examples

``` r
seconds.to.hms(c(1, 60, 3600.5))
#> `seconds.to.hms()` is deprecated, use `format(hms::hms(floor(x)))` instead.
#> [1] "00:00:01" "00:01:00" "01:00:00"
seconds.to.hms(c(100000, -4000.5))
#> [1] "27:46:40"  "-01:06:41"
seconds.to.hms("invalid")
#> Warning: NAs introduced by coercion
#> [1] NA
```
