#' BART commutes to Downtown Berkeley
#'
#' Each row is one BART station and the last trip from that station to
#' Downtown Berkeley (`DBRK`) that arrives by 8:45 am on Wednesday,
#' November 18, 2026. The `DBRK` row is a zero-minute, zero-cost trip,
#' since a student who lives there doesn't need to ride BART.
#'
#' @format A data frame with 50 rows and 12 columns:
#' \describe{
#'   \item{abbr}{Station abbreviation, such as `"MLBR"`.}
#'   \item{name}{Station name.}
#'   \item{city}{City the station is in.}
#'   \item{county}{County the station is in, as BART spells it.}
#'   \item{lat}{Latitude, in decimal degrees.}
#'   \item{lon}{Longitude, in decimal degrees.}
#'   \item{dest}{Destination station abbreviation, always `"DBRK"`.}
#'   \item{depart}{Departure date-time, in Pacific time.}
#'   \item{arrive}{Arrival date-time, in Pacific time.}
#'   \item{minutes}{Trip length, in minutes.}
#'   \item{fare}{Adult Clipper fare for one way, in US dollars.}
#'   \item{transfers}{Number of train changes.}
#' }
#' @source BART API station list (`stn.aspx`, `cmd=stns`) and trip
#'   planner (`sched.aspx`, `cmd=arrive`), <https://api.bart.gov>,
#'   queried November 15, 2026, with `bart_stations()` and `bart_trip()`.
"commutes"