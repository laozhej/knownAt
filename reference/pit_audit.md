# Inspect Validation and Eligibility Diagnostics

Reports source validation and the cutoffs enforced during a knownAt
build. It is an eligibility diagnostic, not proof that every part of an
arbitrary model pipeline is leakage-free.

## Usage

``` r
pit_audit(x, ...)
```

## Arguments

- x:

  A `pit_view` or result returned by
  [`pit_build()`](https://umeshtharukaofficial.github.io/knownAt/reference/pit_build.md).

- ...:

  Reserved for future methods.

## Value

A `pit_audit` object with a check table and supporting counts.

## Examples

``` r
events <- data.frame(
  id = "A",
  event_at = as.Date("2026-01-01"),
  known_at = as.Date("2026-01-02")
)
view <- pit_view(events, id, event_at, known_at)
pit_audit(view)
#> <pit_audit> validation and eligibility diagnostics
#>  check                          status violations
#>  valid_keys_and_clocks          pass   0         
#>  possible_duplicate_source_rows pass   0         
#>  row_id_contract                pass   0         
#>  preknown_source_rows           pass   0         
#>  detail                                                      
#>  Keys and both clocks should be present and finite.          
#>  Exact duplicate rows remain separate facts in version 0.1.  
#>  No row_id was declared; pit_last() may need tie_by.         
#>  Pre-known future events are excluded until their event time.
spine <- data.frame(id = "A", at = as.Date("2026-01-10"))
result <- pit_build(spine, view, at = at,
                    features = list(n = pit_count()))
pit_audit(result)
#> <pit_audit> validation and eligibility diagnostics
#>  check                          status violations
#>  event_time_cutoff              pass   0         
#>  known_time_cutoff              pass   0         
#>  spine_row_preservation         pass   0         
#>  invalid_source_rows            pass   0         
#>  invalid_spine_rows             pass   0         
#>  possible_duplicate_source_rows pass   0         
#>  preknown_source_rows           pass   0         
#>  unmatched_spine_keys           pass   0         
#>  detail                                                                       
#>  Every used row satisfied event_time <= prediction time.                      
#>  Every used row satisfied known_time <= prediction time - safety lag.         
#>  Input spine rows: 1; output rows: 1.                                         
#>  Rows with missing/non-finite keys or clocks are invalid.                     
#>  Invalid spine rows are retained only when strict = FALSE.                    
#>  Exact duplicate physical rows are not silently deduplicated.                 
#>  Rows known before their event time remain protected by the event-time cutoff.
#>  Spine rows with no matching source key receive empty feature values.         
#> 
#> Build counts:
#>  metric                      value
#>  source_rows                 1    
#>  valid_source_rows           1    
#>  spine_rows                  1    
#>  output_rows                 1    
#>  candidate_pairs             1    
#>  excluded_not_known_pairs    0    
#>  excluded_future_event_pairs 0    
#> 
#> Feature coverage:
#>  feature eligible_source_pairs empty_spine_rows
#>  n       1                     0               
```
