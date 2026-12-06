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
#> 1 2026-11-29 23:16:19 1795986979    23.64023 41.53364 1009.939   0        41
#> 2 2026-11-29 23:26:24 1795987584    23.53443 41.60920 1009.960   0        42
#> 3 2026-11-29 23:36:29 1795988189    23.27735 42.17923 1010.173   0        44
#> 4 2026-11-29 23:46:34 1795988794    23.54217 42.33733 1010.475   0        37
#> 5 2026-11-29 23:56:39 1795989399    23.56121 42.09858 1010.220   0        41
#> 6 2026-11-30 00:06:44 1795990004    23.27122 42.57502 1010.010   0        37
filtered_df <- get_data(start_time = start_time, end_time = end_time, urlq = prometheus_url[1])
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-11-29 23:16:19 1795986979    25.10110 36.27437 1008.737   0        10 89626.48 323514.8  102456.6   2     3    4
#> 2 2026-11-29 23:26:24 1795987584    24.96874 36.23626 1008.936   0         8 90557.62 328699.5  103533.8   2     4    5
#> 3 2026-11-29 23:36:29 1795988189    24.91776 36.53121 1009.109   0        12 90492.27 329000.0  103096.0   3     4    4
#> 4 2026-11-29 23:46:34 1795988794    24.85063 37.30406 1009.187   0         9 89347.29 325276.6  101343.6   2     3    3
#> 5 2026-11-29 23:56:39 1795989399    24.68534 37.54352 1009.064   0         5 89433.08 328249.5  101696.0   1     2    3
#> 6 2026-11-30 00:06:44 1795990004    24.61568 37.58261 1009.029   0         8 90797.74 333411.3  102609.6   2     3    3
```
