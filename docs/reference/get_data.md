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
#> 1 2026-11-28 18:24:06 1795883046    25.71179 52.46559 1004.687   0        36
#> 2 2026-11-28 18:34:11 1795883651    25.55986 53.34831 1004.673   0        40
#> 3 2026-11-28 18:44:16 1795884256    25.59018 53.22666 1004.477   0        40
#> 4 2026-11-28 18:54:21 1795884861    25.81373 52.78915 1004.344   0        38
#> 5 2026-11-28 19:04:26 1795885466    25.81792 53.12190 1004.359   0        38
#> 6 2026-11-28 19:14:31 1795886071    25.71663 52.99085 1004.368   0        37
filtered_df <- get_data(start_time = start_time, end_time = end_time, urlq = prometheus_url[1])
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-11-28 18:24:06 1795883046    26.47823 48.12190 1003.462   0         9 70358.97 269387.9  89712.60  19    29   30
#> 2 2026-11-28 18:34:11 1795883651    26.62136 47.99681 1003.449   0         5 69907.00 266091.5  89197.41  11    16   16
#> 3 2026-11-28 18:44:16 1795884256    26.69387 47.98152 1003.249   0         9 69394.40 262964.4  88813.40  14    22   23
#> 4 2026-11-28 18:54:21 1795884861    26.66917 48.07004 1003.166   0         9 68965.13 257585.7  88685.85  12    17   17
#> 5 2026-11-28 19:04:26 1795885466    26.46651 48.17726 1003.170   0        10 70100.31 267890.9  90318.29   9    12   13
#> 6 2026-11-28 19:14:31 1795886071    26.37785 48.80905 1003.177   0         8 69890.92 261628.1  89390.18   9    13   13
```
