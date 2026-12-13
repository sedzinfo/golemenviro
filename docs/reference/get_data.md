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
#> 1 2026-12-05 23:03:49 1796504629    26.71598 30.38262 1018.355   0        43
#> 2 2026-12-05 23:13:54 1796505234    26.38372 32.68982 1018.389   0        39
#> 3 2026-12-05 23:23:59 1796505839    25.96663 34.48847 1018.367   0        40
#> 4 2026-12-05 23:34:04 1796506444    25.60212 34.38838 1018.374   0        42
#> 5 2026-12-05 23:44:09 1796507049    25.37922 34.63208 1018.438   0        33
#> 6 2026-12-05 23:54:14 1796507654    25.11632 34.81163 1018.364   0        37
filtered_df <- get_data(start_time = start_time, end_time = end_time, urlq = prometheus_url[1])
head(filtered_df)
#>                  Date  Timestamp Temperature Humidity Pressure Lux Proximity      NH3 Reducing Oxidising PM1 PM2.5 PM10
#> 1 2026-12-05 23:03:49 1796504629    23.23352 31.24723 1017.379   0         6 91016.71 303314.6  108239.3  34    47   48
#> 2 2026-12-05 23:13:54 1796505234    23.45295 30.59977 1017.400   0         4 93288.09 316346.1  111391.3  32    41   41
#> 3 2026-12-05 23:23:59 1796505839    23.32155 31.72835 1017.352   0        12 90426.98 304365.6  107232.9  29    40   40
#> 4 2026-12-05 23:34:04 1796506444    23.32503 32.39939 1017.333   0        11 88516.13 298659.9  104809.3  30    39   39
#> 5 2026-12-05 23:44:09 1796507049    23.46119 32.33643 1017.447   0        11 88072.50 302791.4  104338.4  30    40   40
#> 6 2026-12-05 23:54:14 1796507654    23.51122 32.52988 1017.366   0         8 88114.64 305422.8  104260.2  27    35   35
```
