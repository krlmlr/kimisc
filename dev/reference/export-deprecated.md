# Exports to an environment

`export()` is deprecated, use
`rlang::env_bind(target.env, a = a, b = b)` instead. (Or call
[`assign()`](https://rdrr.io/r/base/assign.html) or
[`list2env()`](https://rdrr.io/r/base/list2env.html).) This function
exports variables by their name to another environment.

## Usage

``` r
export(..., target.env = .GlobalEnv)
```

## Arguments

- ...:

  variables to be exported.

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
[`thisfile-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/thisfile-deprecated.md),
[`tll-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/tll-deprecated.md),
[`vswitch-deprecated`](http://krlmlr.github.io/kimisc/dev/reference/vswitch-deprecated.md)

## Author

Roland

## Examples

``` r
local({
  newly.created.var <- 5
  export(newly.created.var)
})
#> `export()` is deprecated, use `rlang::env_bind(target.env, a = a, b = b)` instead.
newly.created.var
#> [1] 5
rm(newly.created.var)
#> Warning: object 'newly.created.var' not found
```
