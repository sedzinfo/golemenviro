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
#> 1 2026-12-20 16:04:00 1797775440    24.21602 52.66016 1014.689 0.88715        37
#> 2 2026-12-20 16:14:05 1797776045    24.14312 51.41371 1014.636 0.88715        39
#> 3 2026-12-20 16:24:10 1797776650    24.10409 51.55238 1014.807 0.88715        38
#> 4 2026-12-20 16:34:15 1797777255    24.28699 51.74291 1014.890 0.00000        42
#> 5 2026-12-20 16:44:20 1797777860    24.57278 51.48782 1014.825 0.88715        43
#> 6 2026-12-20 16:54:25 1797778465    24.25828 51.50951 1014.642 0.00000        36
filtered_df <- get_data(
  start_time = start_time,
  end_time = end_time,
  urlq = prometheus_url[1]
)
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure     Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-12-20 16:04:00 1797775440    24.62740 48.70478 1013.514 2.32370         7 74491.20 287295.0  97257.66   9    13   13
#> 2 2026-12-20 16:14:05 1797776045    24.44849 48.51274 1013.498 0.41480        11 74646.87 287534.3  97186.20  10    14   14
#> 3 2026-12-20 16:24:10 1797776650    24.67173 48.35143 1013.649 0.41480         9 74146.57 285866.1  96735.16   9    13   13
#> 4 2026-12-20 16:34:15 1797777255    24.57198 48.35486 1013.694 0.41480        13 74422.13 286103.4  97091.02   7    12   12
#> 5 2026-12-20 16:44:20 1797777860    24.62676 48.35602 1013.643 2.32725         8 74077.87 285038.1  96782.51   9    12   12
#> 6 2026-12-20 16:54:25 1797778465    24.64545 48.41177 1013.483 0.00000        10 73940.67 284096.6  96522.44  10    15   15
```
