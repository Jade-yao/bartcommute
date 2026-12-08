# bartcommute
Yao Yao · *STAT 133, UC Berkeley, Fall 2026 — Project 5*

<!--
About this file
&#10;This file renders to README.md, your repo's front page on GitHub. Render it
with the Preview button (or `quarto render project.qmd`), then commit and
push project.qmd, README.md, and man/figures/ (your plots). Change `title`
to your package's name, and leave the rest of the YAML as it is.
&#10;Fill in the five sections below as Part 5 of the assignment describes.
Give each plot's chunk a `fig-cap`: it becomes the plot's alt text.
&#10;The setup chunk loads your package with load_all(), so the README uses
your latest code. Load your other packages there too.
&#10;The README must render without the API: offline, and without a key. Your
analysis uses the data set you stored in Part 3. For anything that calls
the API, and for test() and check(), run it at the console, show the code
with `eval: false`, and paste the output below it in a plain code block:
&#10;
    ::: {.cell}
    &#10;    ```{.r .cell-code}
    your_function("input")
    ```
    :::
&#10;
    ```
    [the output you got at the console]
    ```
&#10;Never put an API key in this file. Comments like this one don't show up
on GitHub.
-->

## Overview

`bartcommute` is an R package that gets commute information from BART.
`bart_stations()` returns every BART station with its abbreviation,
name, city, county, latitude, and longitude. `bart_trip()` plans the
last trip from one station to another that arrives by a given time, and
returns the departure and arrival times, trip length in minutes, adult
Clipper fare, and number of transfers. The package also includes
`commutes`, a data set of the trip from every station to Downtown
Berkeley.

Both functions call the BART API (<https://api.bart.gov>): the station
list endpoint `stn.aspx` and the trip planner endpoint `sched.aspx`.
They use BART’s public key by default, so you don’t need your own.

The question: which BART stations could a Berkeley student live near and
still make a 9:00 am class, and what would the commute cost each week?
Every trip goes to Downtown Berkeley (`DBRK`) and arrives by 8:45 am on
Wednesday, November 18, 2026.

## Installation

``` r
remotes::install_github("berkeley-stat133-projects/Project5-YaoYao")
```

## Usage

Load the package, then call either function. `bart_stations()` returns
one row per station, `bart_trip()` returns one trip, and `commutes`
stores the trip from every station to Downtown Berkeley.

``` r
head(bart_stations())
```

      abbr                         name          city       county      lat       lon
    1 12TH 12th St./Oakland City Center       Oakland      alameda 37.80377 -122.2715
    2 16TH             16th St./Mission San Francisco sanfrancisco 37.76506 -122.4197
    3 19TH             19th St./Oakland       Oakland      alameda 37.80835 -122.2686
    4 24TH             24th St./Mission San Francisco sanfrancisco 37.75247 -122.4181
    5 ANTC                      Antioch       Antioch Contra Costa 37.99539 -121.7804
    6 ASHB                        Ashby      Berkeley      alameda 37.85280 -122.2701

``` r
bart_trip("MLBR")
```

      orig dest              depart              arrive minutes fare transfers
    1 MLBR DBRK 2026-11-18 07:31:00 2026-11-18 08:31:00      60 6.95         0

``` r
head(commutes)
```

      abbr                         name          city       county      lat
    1 12TH 12th St./Oakland City Center       Oakland      alameda 37.80377
    2 16TH             16th St./Mission San Francisco sanfrancisco 37.76506
    3 19TH             19th St./Oakland       Oakland      alameda 37.80835
    4 24TH             24th St./Mission San Francisco sanfrancisco 37.75247
    5 ANTC                      Antioch       Antioch Contra Costa 37.99539
    6 ASHB                        Ashby      Berkeley      alameda 37.85280
            lon dest              depart              arrive minutes fare transfers
    1 -122.2715 DBRK 2026-11-18 08:32:00 2026-11-18 08:43:00      11 2.55         0
    2 -122.4197 DBRK 2026-11-18 08:13:00 2026-11-18 08:43:00      30 5.45         1
    3 -122.2686 DBRK 2026-11-18 08:34:00 2026-11-18 08:43:00       9 2.55         0
    4 -122.4181 DBRK 2026-11-18 08:11:00 2026-11-18 08:43:00      32 5.50         1
    5 -121.7804 DBRK 2026-11-18 07:27:00 2026-11-18 08:31:00      64 7.35         1
    6 -122.2701 DBRK 2026-11-18 08:41:00 2026-11-18 08:43:00       2 2.55         0

## Analysis

Which BART stations could a Berkeley student live near and still make a
9:00 am class, and what would the commute cost each week?

``` r
commutes_sf <- st_as_sf(commutes, coords = c("lon", "lat"), crs = 4326)

ggplot(commutes_sf) +
  geom_sf(aes(color = minutes)) +
  labs(color = "Commute (minutes)")
```

![Map of BART stations colored by commute time to Downtown Berkeley,
arriving by 8:45 am.](man/figures/README-unnamed-chunk-6-1.png)

Stations within 30 minutes of Downtown Berkeley:

``` r
commutes |>
  filter(minutes <= 30) |>
  select(name, minutes, fare, transfers) |>
  arrange(minutes)
```

                                    name minutes fare transfers
    1                  Downtown Berkeley       0 0.00         0
    2                              Ashby       2 2.55         0
    3                     North Berkeley       2 2.55         0
    4                   El Cerrito Plaza       5 2.55         0
    5                          MacArthur       5 2.55         0
    6                   19th St./Oakland       9 2.55         0
    7               El Cerrito del Norte       9 2.55         0
    8       12th St./Oakland City Center      11 2.55         0
    9                          Rockridge      12 2.55         1
    10                          Richmond      13 2.55         0
    11                      Lake Merritt      14 2.55         0
    12                      West Oakland      16 2.65         1
    13                            Orinda      18 3.25         1
    14                         Fruitvale      19 3.00         0
    15                          Coliseum      22 3.40         0
    16                       Embarcadero      23 5.30         1
    17                         Lafayette      23 4.10         1
    18                    Montgomery St.      24 5.30         1
    19                        Powell St.      26 5.30         1
    20                       San Leandro      26 4.05         0
    21             Civic Center/UN Plaza      28 5.30         1
    22                      Walnut Creek      28 4.60         1
    23                  16th St./Mission      30 5.45         1
    24                          Bay Fair      30 4.40         0
    25 Pleasant Hill/Contra Costa Centre      30 4.80         1

``` r
commutes <- commutes |>
  mutate(weekly_cost = fare * 2 * 5)

ggplot(commutes, aes(x = minutes, y = weekly_cost, color = factor(transfers))) +
  geom_point() +
  labs(
    x = "Commute time (minutes)",
    y = "Weekly cost (US dollars)",
    color = "Transfers"
  )
```

![Scatter plot of commute time against weekly round-trip cost for each
BART station, colored by number of
transfers.](man/figures/README-unnamed-chunk-8-1.png)

The map shows that the shortest commutes cluster around Berkeley, and
the table lists 25 stations within 30 minutes of Downtown Berkeley.
Besides Downtown Berkeley itself, I would live near **Ashby**, **North
Berkeley** (2 minutes each), or **MacArthur** (5 minutes): all three are
direct trips with no transfers and cost the minimum, \$25.50 a week. The
scatter plot shows cost mostly rising with time, except for the SFO and
Oakland Airport stations (\$126 and \$113.50 a week), because BART adds
a premium fare to trips to and from its airport stations.

One limitation: the data only measure the train ride on one Wednesday
morning, not the walk to the station or from Downtown Berkeley to class.

## Testing

The tests in `tests/testthat/` check these cases.

**Typical inputs**

- `bart_stations()` returns the six columns `abbr`, `name`, `city`,
  `county`, `lat`, and `lon`, in order, with `lat` and `lon` as numbers.
- `bart_trip("MLBR")` returns one row with the seven columns in order,
  with `minutes` and `fare` as numbers.
- Rules every trip follows: `fare` and `minutes` are positive, and
  `minutes` equals the time between `depart` and `arrive`.

**Edge cases**

- `bart_trip("MLBR")` has 0 transfers, and `bart_trip("DUBL")` has 1.

**Error cases**

- `bart_trip()` stops with a clear message if `orig` is not a single
  string, such as `123` or `c("MLBR", "DUBL")`.
- `bart_trip("XXXX")`, a station that doesn’t exist, errors with BART’s
  HTTP 400 message.

**Bug test**

A classmate reported that `bart_trip("DBRK")` failed with HTTP 400.
Because `dest` defaults to `"DBRK"`, the origin and destination were the
same station, and BART’s trip planner can’t plan that trip. I decided
that a student who lives at Downtown Berkeley doesn’t need to ride BART,
so the function should return a trip with 0 minutes, a \$0 fare, and 0
transfers. I wrote a test for that first, watched it fail, and then
added a check to `bart_trip()` that returns this row without calling the
API.

``` r
devtools::test()
```

    [ FAIL 0 | WARN 0 | SKIP 0 | PASS 18 ]

``` r
devtools::check()
```

    0 errors ✔ | 0 warnings ✔ | 0 notes ✔
