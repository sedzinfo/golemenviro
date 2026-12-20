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
start_time <- format(Sys.time() - 60 * 60 * 24 * 7, "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
end_time <- format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
filtered_df <- get_data(start_time = start_time, end_time = end_time, urlq = prometheus_url[2])
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity
#> 1 2026-12-13 21:10:44 1797189044    35.07438 22.32294 1015.521   0        40
#> 2 2026-12-13 21:20:49 1797189649    34.27238 23.15090 1015.571   0        35
#> 3 2026-12-13 21:30:54 1797190254    33.41554 23.94794 1015.585   0        46
#> 4 2026-12-13 21:40:59 1797190859    32.71937 24.85480 1015.638   0        46
#> 5 2026-12-13 21:51:04 1797191464    32.19063 25.38853 1015.736   0        45
#> 6 2026-12-13 22:01:09 1797192069    31.70867 25.94893 1015.807   0        41
filtered_df <- get_data(start_time = start_time, end_time = end_time, urlq = prometheus_url[1])
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-12-13 21:10:44 1797189044    24.62360 30.98983 1014.634   0        11 85385.74 271224.4  107016.9  40    55   55
#> 2 2026-12-13 21:20:49 1797189649    24.61030 31.15142 1014.659   0        13 84699.50 268317.2  106399.1  42    56   56
#> 3 2026-12-13 21:30:54 1797190254    25.02447 30.87126 1014.681   0         7 83900.64 264728.9  105732.9  41    56   56
#> 4 2026-12-13 21:40:59 1797190859    25.26861 30.63275 1014.714   0         7 83860.93 264937.8  105388.6  44    59   60
#> 5 2026-12-13 21:51:04 1797191464    25.08622 30.87570 1014.818   0        10 84059.68 266196.8  105547.3  48    63   64
#> 6 2026-12-13 22:01:09 1797192069    25.36487 30.57519 1014.877   0         7 84039.78 265986.3  105467.9  49    63   64
```
