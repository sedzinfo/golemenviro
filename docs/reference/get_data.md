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
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity
#> 1 2026-12-22 18:41:21 1797957681    28.10953 42.66069 1008.581   0        40
#> 2 2026-12-22 18:51:26 1797958286    29.24342 40.65702 1008.544   0        40
#> 3 2026-12-22 19:01:31 1797958891    30.27151 38.92643 1008.658   0        39
#> 4 2026-12-22 19:11:36 1797959496    31.23897 37.42469 1008.645   0        41
#> 5 2026-12-22 19:21:41 1797960101    32.10450 35.92886 1008.703   0        42
#> 6 2026-12-22 19:31:46 1797960706    32.68485 34.81274 1008.714   0        43
filtered_df <- get_data(
  start_time = start_time,
  end_time = end_time,
  urlq = prometheus_url[1]
)
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-12-22 18:41:21 1797957681    27.22395 41.30260 1007.551   0        10 72000.00 249328.4  93923.94   4     5    5
#> 2 2026-12-22 18:51:26 1797958286    27.15397 41.37483 1007.511   0        12 72166.45 251615.5  94519.24   5     6    6
#> 3 2026-12-22 19:01:31 1797958891    27.22839 41.32494 1007.575   0         8 72567.70 253645.0  94312.64   4     5    5
#> 4 2026-12-22 19:11:36 1797959496    27.19862 41.50892 1007.646   0        10 73360.81 257187.2  94611.25   5     8    8
#> 5 2026-12-22 19:21:41 1797960101    27.14289 41.70390 1007.775   0         6 72668.41 256789.6  94243.90   3     5    6
#> 6 2026-12-22 19:31:46 1797960706    27.02351 41.89845 1007.717   0         8 72819.76 258185.5  94450.31   5     7    7
```
