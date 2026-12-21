# Comparing Feast and knownAt

Feast point-in-time retrieval uses the feature event timestamp by default.
Its optional created timestamp filtering can also exclude rows created after
the entity timestamp on supported offline stores. See the
[Feast point-in-time join documentation](https://docs.feast.dev/getting-started/concepts/point-in-time-joins)
for store support and configuration. knownAt always requires both event and
known time for a row to be eligible.

A backfill illustrates the difference. At January 10, a January 5 event
that arrived January 12 is visible to an event-only filter but not to a
dual-clock filter. The following Python example counts rows using both
predicates on the same data. The event-only calculation is a local comparison,
not a Feast integration or benchmark.

```python
import pandas as pd
from knownat import pit_build, pit_count, pit_view

events = pd.DataFrame({
    "id": [1, 1],
    "event": pd.to_datetime(["2026-01-01", "2026-01-05"]),
    "known": pd.to_datetime(["2026-01-02", "2026-01-12"]),
})
at = pd.Timestamp("2026-01-10")
event_only = int((events["event"] <= at).sum())
view = pit_view(events, key="id", event_time="event", known_time="known")
result = pit_build(pd.DataFrame({"id": [1], "at": [at]}), view, at="at",
                   features={"n": pit_count()})
print(event_only, result["n"].iloc[0])  # 2 1
```

These counts are calculated from the two synthetic rows above. When created
time filtering is enabled in Feast and the created timestamp represents
availability, the late row is excluded there too.
