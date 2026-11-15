test_that("bart_stations() returns the six columns in order", {
  expect_equal(
    names(bart_stations()),
    c("abbr", "name", "city", "county", "lat", "lon")
  )
})

test_that("bart_stations() returns lat and lon as numbers", {
  stations <- bart_stations()
  expect_equal(class(stations$lat), "numeric")
  expect_equal(class(stations$lon), "numeric")
})