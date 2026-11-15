test_that("bart_trip() returns one row with seven columns in order", {
  trip <- bart_trip("MLBR")
  expect_equal(nrow(trip), 1)   
  expect_equal(names(trip), c("orig", "dest", "depart", "arrive", "minutes", "fare", "transfers"))   
})

test_that("bart_trip() returns minutes and fare as numbers", {
  trip <- bart_trip("MLBR")
  expect_equal(class(trip$minutes), "numeric")
  expect_equal(class(trip$fare), "numeric")
})

test_that("fare and minutes are positive", {
  trip <- bart_trip("MLBR")
  expect_true(trip$fare > 0)
  expect_true(trip$minutes > 0)
})

test_that("minutes equals the time between depart and arrive", {
  trip <- bart_trip("MLBR")
  expect_equal(
    trip$minutes,
    as.numeric(difftime(trip$arrive, trip$depart, units = "mins"))
  )
})

test_that("bart_trip() counts transfers: 0 for MLBR, 1 for DUBL", {
  expect_equal(bart_trip("MLBR")$transfers, 0)
  expect_equal(bart_trip("DUBL")$transfers, 1)
})

test_that("bart_trip() stops if orig is not a single string", {
  expect_error(bart_trip(123), "single string")
  expect_error(bart_trip(c("MLBR", "DUBL")), "single string")
})

test_that("bart_trip() errors for a station that doesn't exist", {
  expect_error(bart_trip("XXXX"), "400")
})

test_that("bart_trip() returns a zero-cost, zero-minute trip when orig is dest", {
  trip <- bart_trip("DBRK")
  expect_equal(trip$minutes, 0)
  expect_equal(trip$fare, 0)
  expect_equal(trip$transfers, 0)
})