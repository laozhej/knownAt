# Late-arriving transactions (example data)

Simulated transactions where some records become known days after they
occur, for demonstrating dual-clock feature engineering.

## Format

A data frame with 200 rows and 4 columns:

- customer:

  Customer identifier.

- event_time:

  Date the transaction occurred.

- known_time:

  Date the transaction became known to the system.

- amount:

  Transaction amount.

## Source

Simulated with a fixed seed; see `data-raw/late_arriving.R`.
