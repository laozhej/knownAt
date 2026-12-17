test_that("calendar month window excludes older events", {
  events <- data.frame(
    id = c("A", "A"),
    event_at = as.Date(c("2026-01-15", "2026-02-20")),
    known_at = as.Date(c("2026-01-16", "2026-02-21")),
    amount = c(10, 5)
  )
  spine <- data.frame(id = "A", at = as.Date("2026-03-01"))
  view <- pit_view(events, id, event_at, known_at)
  out <- pit_build(spine, view, at = at, features = list(
    total = pit_sum(amount, window = "1 calendar month")
  ))
  expect_equal(out$total, 5)
})
