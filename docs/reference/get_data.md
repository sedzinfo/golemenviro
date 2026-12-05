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
#> 1 2026-11-28 22:45:57 1795898757    25.79340 54.93550 1003.966   0        37
#> 2 2026-11-28 22:56:02 1795899362    26.20920 54.08414 1003.945   0        39
#> 3 2026-11-28 23:06:07 1795899967    26.40565 53.61654 1004.000   0        41
#> 4 2026-11-28 23:16:12 1795900572    26.38630 53.31221 1004.142   0        36
#> 5 2026-11-28 23:26:17 1795901177    26.36759 53.32923 1004.173   0        44
#> 6 2026-11-28 23:36:22 1795901782    26.43662 52.97463 1004.032   0        38
filtered_df <- get_data(start_time = start_time, end_time = end_time, urlq = prometheus_url[1])
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-11-28 22:45:57 1795898757    26.40856 50.47649 1002.737   0        16 66389.17 234138.4  83425.66   9    12   12
#> 2 2026-11-28 22:56:02 1795899362    26.38006 50.45356 1002.697   0        14 66663.35 234566.0  83761.77   8    12   12
#> 3 2026-11-28 23:06:07 1795899967    26.33763 50.59690 1002.826   0        14 66571.82 235597.6  83880.78   7    10   10
#> 4 2026-11-28 23:16:12 1795900572    26.30153 50.64597 1002.910   0         6 66877.45 236984.5  84199.15   9    12   12
#> 5 2026-11-28 23:26:17 1795901177    26.27177 50.69518 1002.956   0        14 66923.42 237945.7  84358.87   9    13   14
#> 6 2026-11-28 23:36:22 1795901782    26.38640 50.34819 1002.897   0         7 67046.19 239001.5  84458.89   8    10   10
```
