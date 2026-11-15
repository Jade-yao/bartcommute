#' Plan a BART trip that arrives by a given time
#'
#' Requests BART's trip planner for the last trip from one station to
#' another that arrives by a given time, and returns its departure and
#' arrival times, trip length, adult Clipper fare, and number of transfers.
#'
#' @param orig Abbreviation of the origin station, such as `"MLBR"`.
#' @param dest Abbreviation of the destination station. Defaults to
#'   `"DBRK"` (Downtown Berkeley).
#' @param arrive_by Time to arrive by, such as `"8:45am"`.
#' @param date Date of the trip, as `"mm/dd/yyyy"`.
#' @param key A BART API key. Defaults to BART's public key.
#' @returns A data frame with one row and seven columns: `orig`, `dest`,
#'   `depart`, `arrive` (date-times in Pacific time), `minutes` (trip
#'   length), `fare` (adult Clipper fare in dollars), and `transfers`
#'   (number of train changes).
#' @examples
#' bart_trip("MLBR")
#' @export
bart_trip <- function(orig, dest = "DBRK", arrive_by = "8:45am",
                      date = "11/18/2026", key = "MW9S-E7SL-26DU-VV8V") {
    if (!is.character(orig) || length(orig) != 1) {
    stop("`orig` must be a single string, such as \"MLBR\".")
  }

    if (orig == dest) {
    arrive_time <- lubridate::mdy_hm(
      paste(date, arrive_by),
      tz = "America/Los_Angeles"
    )
    return(data.frame(
      orig      = orig,
      dest      = dest,
      depart    = arrive_time,
      arrive    = arrive_time,
      minutes   = 0,
      fare      = 0,
      transfers = 0
    ))
  }

  api_url <- "https://api.bart.gov/api/sched.aspx"
    
  res <- httr2::request(api_url) |>
    httr2::req_url_query(
      cmd  = "arrive",
      orig = orig,
      dest = dest,
      date = date,
      time = arrive_by,
      b    = "0",
      a    = "0",
      key  = key,
      json = "y"
    ) |>
    httr2::req_perform()
  
  data_simple <- httr2::resp_body_json(res, simplifyVector = TRUE)

  trip <- data_simple$root$schedule$request$trip
  
  data.frame(
    orig      = trip$`@origin`,
    dest      = trip$`@destination`,
    depart    = lubridate::mdy_hm(
      paste(trip$`@origTimeDate`, trip$`@origTimeMin`),
      tz = "America/Los_Angeles"
    ),
    arrive    = lubridate::mdy_hm(
      paste(trip$`@destTimeDate`, trip$`@destTimeMin`),
      tz = "America/Los_Angeles"
    ),
    minutes   = as.numeric(trip$`@tripTime`),
    fare      = as.numeric(trip$`@fare`),
    transfers = nrow(trip$leg) - 1
  )
}


