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
#> 1 2026-12-20 17:05:08 1797779108    24.86600 50.20110 1014.794   0        43
#> 2 2026-12-20 17:15:13 1797779713    24.78762 50.99188 1014.780   0        36
#> 3 2026-12-20 17:25:18 1797780318    24.40376 51.18702 1014.857   0        39
#> 4 2026-12-20 17:35:23 1797780923    24.55569 50.87025 1014.836   0        36
#> 5 2026-12-20 17:45:28 1797781528    24.54053 50.95143 1014.943   0        37
#> 6 2026-12-20 17:55:33 1797782133    24.70504 51.10071 1015.003   0        40
filtered_df <- get_data(
  start_time = start_time,
  end_time = end_time,
  urlq = prometheus_url[1]
)
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-12-20 17:05:08 1797779108    24.63278 48.58311 1013.628   0        12 73530.82 280727.0  96428.09   9    14   15
#> 2 2026-12-20 17:15:13 1797779713    24.91491 47.80802 1013.706   0        41 73445.76 279809.2  96310.31   8    11   11
#> 3 2026-12-20 17:25:18 1797780318    24.77812 48.17644 1013.714   0         3 73259.02 275294.1  96286.77  10    17   18
#> 4 2026-12-20 17:35:23 1797780923    24.67901 48.56750 1013.689   0         8 72183.12 267041.6  95700.78   9    13   13
#> 5 2026-12-20 17:45:28 1797781528    24.74456 48.51907 1013.772   0         7 72233.15 267678.2  95887.81   8    11   11
#> 6 2026-12-20 17:55:33 1797782133    24.83670 48.32719 1013.827   0        14 72099.82 267041.6  95397.85   9    12   13
```
