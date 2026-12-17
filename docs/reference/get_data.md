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
#> 1 2026-12-10 15:07:06 1796908026    21.49163 41.95252 1009.123   0        39
#> 2 2026-12-10 15:17:11 1796908631    21.55066 41.84255 1009.071   0        44
#> 3 2026-12-10 15:27:16 1796909236    21.49550 42.10909 1008.987   0        35
#> 4 2026-12-10 15:37:21 1796909841    21.53453 42.03385 1008.907   0        41
#> 5 2026-12-10 15:47:26 1796910446    21.48228 41.63359 1008.995   0        42
#> 6 2026-12-10 15:57:31 1796911051    21.44938 41.80744 1008.859   0        39
filtered_df <- get_data(start_time = start_time, end_time = end_time, urlq = prometheus_url[1])
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-12-10 15:07:06 1796908026    21.84473 38.52217 1007.870   0        12 85955.93 322494.6  108678.4  15    20   21
#> 2 2026-12-10 15:17:11 1796908631    22.06068 38.13024 1007.785   0        13 86099.19 323368.7  109009.2  16    21   21
#> 3 2026-12-10 15:27:16 1796909236    21.95999 38.16344 1007.753   0         4 86283.82 324100.3  108981.6  15    20   21
#> 4 2026-12-10 15:37:21 1796909841    21.97740 38.11375 1007.670   0        13 86427.75 324540.5  109036.8  15    18   18
#> 5 2026-12-10 15:47:26 1796910446    21.86531 38.28490 1007.790   0         9 86510.12 325129.2  109341.4  15    18   18
#> 6 2026-12-10 15:57:31 1796911051    21.91408 38.18555 1007.628   0         7 86427.75 324834.6  109369.1  16    19   19
```
