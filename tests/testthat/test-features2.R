test_that("median sd distinct recency", {
  events <- data.frame(
    id = 1L, channel = c("a", "b", "a"),
    event_time = as.Date(c("2026-01-01", "2026-01-03", "2026-01-05")),
    known_time = as.Date(c("2026-01-01", "2026-01-03", "2026-01-12")),
    amount = c(10, 20, 30)
  )
  spine <- data.frame(id = 1L, at = as.Date("2026-01-10"))
  view <- pit_view(events, key = id, event_time = event_time, known_time = known_time)
  out <- pit_build(spine, view, at = at, features = list(
    med = pit_median(amount), s = pit_sd(amount),
    d = pit_distinct(channel), r = pit_recency()))
  expect_equal(out$med, 15)
  expect_equal(out$d, 2L)
  expect_equal(out$r, 7)
})


test_that("distinct counts handle missing values according to na_rm", {
  events <- data.frame(
    id = 1L, value = c("a", NA, "a", NA, "b"),
    event = as.Date("2026-01-01") + 0:4,
    known = as.Date("2026-01-01") + 0:4
  )
  spine <- data.frame(id = 1L, at = as.Date("2026-01-10"))
  view <- pit_view(events, key = id, event_time = event, known_time = known)
  out <- pit_build(spine, view, at = at, features = list(
    remove = pit_distinct(value), keep = pit_distinct(value, na_rm = FALSE)
  ))
  expect_equal(out$remove, 2L)
  expect_equal(out$keep, 3L)
})

test_that("recency is missing when no valid event is eligible", {
  events <- data.frame(
    id = c(1L, 1L),
    event = as.Date(c(NA, "2026-02-01")),
    known = as.Date(c("2026-01-01", "2026-01-01"))
  )
  spine <- data.frame(id = 1L, at = as.Date("2026-01-10"))
  for (source in list(events[0, ], events)) {
    view <- pit_view(source, key = id, event_time = event, known_time = known)
    out <- pit_build(spine, view, at = at, features = list(r = pit_recency()),
                     strict = FALSE)
    expect_true(is.na(out$r))
  }
  view <- pit_view(events, key = id, event_time = event, known_time = known)
  expect_error(pit_build(spine, view, at = at, features = list(r = pit_recency())))
})
test_that("median of an all-missing window is NA", {
  events <- data.frame(
    id = 1L, event = as.Date("2026-01-01") + 0:1,
    known = as.Date("2026-01-01") + 0:1, amount = c(NA_real_, NA_real_)
  )
  view <- pit_view(events, key = id, event_time = event, known_time = known)
  spine <- data.frame(id = 1L, at = as.Date("2026-01-04"))
  expect_no_warning(out <- pit_build(spine, view, at = at, features = list(
    removed = pit_median(amount, "7 days"),
    retained = pit_median(amount, "7 days", na_rm = FALSE)
  )))
  expect_true(is.na(out$removed))
  expect_true(is.na(out$retained))
})
