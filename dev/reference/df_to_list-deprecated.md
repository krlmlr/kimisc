# Converts a name-value data frame to a named list

`df_to_list()` is deprecated, use
[`tibble::deframe()`](https://tibble.tidyverse.org/reference/enframe.html)
instead. This function converts a data frame back to a list. It is the
reverse operation to
[`list_to_df()`](https://krlmlr.github.io/kimisc/dev/reference/list_to_df-deprecated.md).

## Usage

``` r
df_to_list(df_for_list)
```

## Arguments

- df_for_list:

  The data frame to be converted to a list

## Value

A list with one item per row, taken from the value column. The items are
named by the name column, unless the names are the positions of the
items.

## Details

In a data frame with more than two columns, heuristics are applied to
detect the name and value column.

## See also

Other deprecated functions:
[`coalesce.na-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/coalesce.na-deprecated.md),
[`export-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/export-deprecated.md),
[`hms.to.seconds-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/hms.to.seconds-deprecated.md),
[`in.interval.lo-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/in.interval.lo-deprecated.md),
[`in.interval.ro-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/in.interval.ro-deprecated.md),
[`kimisc-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/kimisc-deprecated.md),
[`list_to_df-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/list_to_df-deprecated.md),
[`nc-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/nc-deprecated.md),
[`nin.interval.lo-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/nin.interval.lo-deprecated.md),
[`nin.interval.ro-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/nin.interval.ro-deprecated.md),
[`nlist-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/nlist-deprecated.md),
[`ofactor-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/ofactor-deprecated.md),
[`sample.rows-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/sample.rows-deprecated.md),
[`seconds.to.hms-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/seconds.to.hms-deprecated.md),
[`thisfile-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/thisfile-deprecated.md),
[`tll-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/tll-deprecated.md),
[`vswitch-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/vswitch-deprecated.md)
