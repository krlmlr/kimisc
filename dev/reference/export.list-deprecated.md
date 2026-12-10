# Exports to an environment

`export.list()` is deprecated, use
`list2env(arg.list, envir = target.env)` instead. Rename the list with
[`stats::setNames()`](https://rdrr.io/r/stats/setNames.html) first where
`arg.names` was used, or call
[`assign()`](https://rdrr.io/r/base/assign.html) for each item. This
function is a wrapper around
[`assign()`](https://rdrr.io/r/base/assign.html) that exports the
contents of a named list to an environment. The variable names in the
target environment are constructed from the names of the list items or
taken from a separate argument.

## Usage

``` r
export.list(arg.list, arg.names = names(arg.list), target.env = .GlobalEnv)
```

## Arguments

- arg.list:

  list of objects, possibly named.

- arg.names:

  names to use for the items in the target environment. Use the names of
  `arg.list` by default.

- target.env:

  The target environment. Use the global environment by default.

## Value

Invisible `NULL`.

## References

<https://stackoverflow.com/a/17484932/946850>

## See also

[`list2env()`](https://rdrr.io/r/base/list2env.html),
[`assign()`](https://rdrr.io/r/base/assign.html)

Other deprecated functions:
[`coalesce.na-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/coalesce.na-deprecated.md),
[`df_to_list-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/df_to_list-deprecated.md),
[`export-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/export-deprecated.md),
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
[`thisfile-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/thisfile-deprecated.md),
[`tll-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/tll-deprecated.md),
[`vswitch-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/vswitch-deprecated.md)

## Author

Roland

## Examples

``` r
export.list(list(newly.created.var = 5))
#> `export.list()` is deprecated, use `list2env(arg.list, envir = target.env)` instead.
newly.created.var
#> [1] 5
rm(newly.created.var)
#> Warning: object 'newly.created.var' not found
```
