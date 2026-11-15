## code to prepare `commutes` dataset goes here

devtools::load_all()

stations <- bart_stations()

trips <- lapply(stations$abbr, bart_trip) |>
  dplyr::bind_rows()

commutes <- dplyr::left_join(
  x  = stations,
  y  = trips,
  by = dplyr::join_by(abbr == orig)
)

usethis::use_data(commutes, overwrite = TRUE)
