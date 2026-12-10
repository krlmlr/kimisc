# Determines the path of the currently running script

`thisfile()` is deprecated, use `whereami::thisfile()` instead.
`thisfile_source()` is deprecated, use `whereami::thisfile_source()`
instead. `thisfile_r()` is deprecated, use `whereami::thisfile_r()`
instead. `thisfile_rscript()` is deprecated, use
`whereami::thisfile_rscript()` instead. `thisfile_knit()` is deprecated,
use `whereami::thisfile_knit()` instead. R does not store nor export the
path of the currently running script. This is an attempt to circumvent
this limitation by applying heuristics (such as call stack and argument
inspection) that work in many cases.

## Usage

``` r
thisfile()

thisfile_source()

thisfile_r()

thisfile_rscript()

thisfile_knit()
```

## Value

The path of the currently running script, NULL if it cannot be
determined.

## Details

This functions currently work only if the script was `source`d,
processed with `knitr`, or run with `Rscript` or using the `--file`
parameter to the `R` executable. For code run with `Rscript`, the exact
value of the parameter passed to `Rscript` is returned.

## References

<https://stackoverflow.com/q/1815606/946850>

## See also

[`base::source()`](https://rdrr.io/r/base/source.html),
[`utils::Rscript()`](https://rdrr.io/r/utils/Rscript.html),
[`base::getwd()`](https://rdrr.io/r/base/getwd.html)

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
[`nc-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/nc-deprecated.md),
[`nin.interval.lo-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/nin.interval.lo-deprecated.md),
[`nin.interval.ro-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/nin.interval.ro-deprecated.md),
[`nlist-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/nlist-deprecated.md),
[`ofactor-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/ofactor-deprecated.md),
[`sample.rows-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/sample.rows-deprecated.md),
[`seconds.to.hms-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/seconds.to.hms-deprecated.md),
[`tll-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/tll-deprecated.md),
[`vswitch-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/vswitch-deprecated.md)

## Author

Kirill Müller, Hadley Wickham, Michael R. Head

## Examples

``` r
if (FALSE) { # \dontrun{
thisfile()
} # }
```
