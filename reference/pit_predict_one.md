# Online single-row prediction-time features

Online single-row prediction-time features

## Usage

``` r
pit_predict_one(view, key_values, at, features, safety_lag = 0, strict = TRUE)
```

## Arguments

- view:

  A `pit_view`.

- key_values:

  Named list of entity key values.

- at:

  Prediction time (Date or POSIXct, length 1).

- features:

  Named list of feature specifications.

- safety_lag:

  Safety lag, as in
  [`pit_build()`](https://umeshtharukaofficial.github.io/knownAt/reference/pit_build.md).

- strict:

  Strict validation, as in
  [`pit_build()`](https://umeshtharukaofficial.github.io/knownAt/reference/pit_build.md).

## Value

Named list of feature values.
