# Historical feature specification

Historical feature specification

## Usage

``` r
pit_distinct(column, window = NULL, na_rm = TRUE)
```

## Arguments

- column:

  Bare source-column name or a single column-name string.

- window:

  Optional fixed lookback duration.

- na_rm:

  Whether missing values are removed.

## Value

A feature specification for
[`pit_build()`](https://umeshtharukaofficial.github.io/knownAt/reference/pit_build.md).
