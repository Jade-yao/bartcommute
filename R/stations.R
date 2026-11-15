#' Get BART Station Information
#' 
#' Retrieves information about BART stations.
#' 
#' @param key A BART API key. Defaults to BART's public key.
#' @returns A data frame with one row per station and six columns: `abbr`,
#'   `name`, `city`, `county`, `lat`, and `lon`. `lat` and `lon` are numeric.
#' @examples
#' stations <- bart_stations()
#' @export
bart_stations <-function(key = "MW9S-E7SL-26DU-VV8V") {
  api_url <- "https://api.bart.gov/api/stn.aspx"

  res <- httr2::request(api_url) |>
    httr2::req_url_query(
      cmd  = "stns",
      key  = key,
      json = "y"
    ) |>
    httr2::req_perform()
  
  data_simple <- httr2::resp_body_json(res, simplifyVector = TRUE)
  
  stations <- data_simple$root$stations$station

  data.frame(
    abbr   = stations$abbr,
    name   = stations$name,
    city   = stations$city,
    county = stations$county,
    lat    = as.numeric(stations$gtfs_latitude),
    lon    = as.numeric(stations$gtfs_longitude)
  )
}
