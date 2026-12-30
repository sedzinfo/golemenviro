# Get Data from Prometheus

Downloads the readings of all the sensors of a Pimoroni Enviro or
Enviro+ from Prometheus, at about 1000 points in time between
`start_time` and `end_time`. When these are an hour or more apart (a
window of about 6 weeks or more), each point is the average of the
readings since the previous one, so that the day and night cycle does
not show up as noise; otherwise it is the reading at that time.

## Usage

``` r
get_data(
  start_time = format(Sys.time() - 60 * 60 * 24 * 7, "%Y-%m-%dT%H:%M:%SZ", tz =
    "UTC"),
  end_time = format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"),
  urlq
)
```

## Arguments

- start_time:

  start time, in UTC, in this format: "2025-01-31T11:48:08Z"

- end_time:

  end time, in UTC, in this format: "2025-02-07T11:48:33Z"

- urlq:

  Prometheus url

## Value

A data frame with the Date and the Timestamp of the readings and one
column per sensor, or `NULL`, with a message, when the server cannot be
reached or sends no data. Sensors whose readings never change are left
out, as the device does not have them.

## Examples

``` r
prometheus_url <- c(
  "http://pip1.crabdance.com:1507/api/v1/query_range",
  "http://pip1.crabdance.com:1505/api/v1/query_range"
)
start_time <- format(
  Sys.time() - 60 * 60 * 24 * 7,
  "%Y-%m-%dT%H:%M:%SZ",
  tz = "UTC"
)
end_time <- format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
filtered_df <- get_data(
  start_time = start_time,
  end_time = end_time,
  urlq = prometheus_url[2]
)
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure     Lux Proximity
#> 1 2026-12-23 10:17:42 1798013862    25.60470 47.01553 1010.756 0.88715        35
#> 2 2026-12-23 10:27:47 1798014467    25.53792 47.03803 1010.699 0.00000        38
#> 3 2026-12-23 10:37:52 1798015072    25.32051 47.30378 1010.791 0.88715        45
#> 4 2026-12-23 10:47:57 1798015677    25.34470 47.31579 1010.743 0.88715        42
#> 5 2026-12-23 10:58:02 1798016282    25.36212 47.16420 1010.565 0.88715        39
#> 6 2026-12-23 11:08:07 1798016887    25.53405 46.74586 1010.561 0.88715        42
filtered_df <- get_data(
  start_time = start_time,
  end_time = end_time,
  urlq = prometheus_url[1]
)
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-12-23 10:17:42 1798013862    26.09951 44.34071 1009.678   0         8 72618.03 255406.0  98289.29  10    15   15
#> 2 2026-12-23 10:27:47 1798014467    26.09698 44.25171 1009.610   0         9 73752.50 259291.1  98895.49  11    14   14
#> 3 2026-12-23 10:37:52 1798015072    26.06721 44.24026 1009.640   0        10 73191.24 258386.0  99114.89  11    15   16
#> 4 2026-12-23 10:47:57 1798015677    26.25942 43.75840 1009.617   0        11 73923.54 260607.8  99555.56  12    17   17
#> 5 2026-12-23 10:58:02 1798016282    26.19704 43.84121 1009.455   0         9 73462.76 260404.5  99703.00  12    16   17
#> 6 2026-12-23 11:08:07 1798016887    26.04409 44.01202 1009.423   0         9 73428.76 261321.3  99826.09  12    16   16
```
