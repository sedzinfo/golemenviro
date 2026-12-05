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
#> 1 2026-11-28 23:15:44 1795900544    26.39985 53.40021 1004.126   0        31
#> 2 2026-11-28 23:25:49 1795901149    26.43759 53.13827 1004.144   0        40
#> 3 2026-11-28 23:35:54 1795901754    26.51727 53.01178 1004.041   0        41
#> 4 2026-11-28 23:45:59 1795902359    26.45598 52.93422 1003.926   0        31
#> 5 2026-11-28 23:56:04 1795902964    26.05566 53.81125 1003.920   0        41
#> 6 2026-11-29 00:06:09 1795903569    26.10953 53.68431 1003.855   0        40
filtered_df <- get_data(start_time = start_time, end_time = end_time, urlq = prometheus_url[1])
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-11-28 23:15:44 1795900544    26.30153 50.64597 1002.910   0         6 66877.45 236984.5  84199.15   9    12   12
#> 2 2026-11-28 23:25:49 1795901149    26.27177 50.69518 1002.956   0        14 66923.42 237945.7  84358.87   9    13   14
#> 3 2026-11-28 23:35:54 1795901754    26.38640 50.34819 1002.897   0         7 67046.19 239001.5  84458.89   8    10   10
#> 4 2026-11-28 23:45:59 1795902359    26.41015 50.26545 1002.754   0         9 67000.12 239089.8  84599.14   7    11   12
#> 5 2026-11-28 23:56:04 1795902964    26.42693 50.14920 1002.714   0        11 66954.09 238121.2  84699.50   9    12   12
#> 6 2026-11-29 00:06:09 1795903569    26.26354 50.46176 1002.631   0         8 67184.60 239178.2  85001.43   7     9    9
```
