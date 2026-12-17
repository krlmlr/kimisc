# Converts a list to a name-value data frame

`list_to_df()` is deprecated, use
[`tibble::enframe()`](https://tibble.tidyverse.org/reference/enframe.html)
instead. This function coerces its input to a list and returns a data
frame with as many rows as there are list items in the input, and two
columns (one for the names, one for the values). If the list is not
named, the natural sequence will be used as item names.

## Usage

``` r
list_to_df(list_for_df)
```

## Arguments

- list_for_df:

  The object to be converted to a data frame

## Value

A data frame with one row per list item and two columns. The column
`name` holds the names of the items, or their positions as integers if
the list is not named. The list column `value` holds the items.

## See also

Other deprecated functions:
[`coalesce.na-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/coalesce.na-deprecated.md),
[`df_to_list-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/df_to_list-deprecated.md),
[`export-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/export-deprecated.md),
[`hms.to.seconds-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/hms.to.seconds-deprecated.md),
[`in.interval.lo-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/in.interval.lo-deprecated.md),
[`in.interval.ro-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/in.interval.ro-deprecated.md),
[`kimisc-deprecated`](https://krlmlr.github.io/kimisc/dev/reference/kimisc-deprecated.md),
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
