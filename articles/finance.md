# Finance: late-arriving transactions

A transaction that occurs on January 5 but settles into the warehouse on
January 12 must not inform a January 10 credit decision.

``` r

tx <- data.frame(
  customer = 1L,
  occurred = as.Date(c("2026-01-01", "2026-01-05")),
  loaded = as.Date(c("2026-01-02", "2026-01-12")),
  amount = c(10, 50)
)
spine <- data.frame(customer = 1L, at = as.Date("2026-01-10"))
view <- pit_view(tx, key = customer, event_time = occurred,
                 known_time = loaded)
pit_build(spine, view, at = at,
          features = list(total = pit_sum(amount), n = pit_count()))
#>   customer         at total n
#> 1        1 2026-01-10    10 1
#> 
#> <knownAt> 1 spine row(s); use pit_audit() for diagnostics.
```

The total is 10, not 60: the late-arriving 50 was not known on January
10.
