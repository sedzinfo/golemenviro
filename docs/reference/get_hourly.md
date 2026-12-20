# Get the hourly averages of one sensor

Asks Prometheus for the average of each clock hour of the last `days`
days, for the Daily Pattern tab. The average Prometheus gives at a time
covers the hour before it, so it is filed under the hour that starts one
hour earlier, in the time zone of the app.

## Usage

``` r
get_hourly(urlq, metric, days = 30, end_time = Sys.time())
```

## Arguments

- urlq:

  Prometheus query_range url.

- metric:

  Name of the metric, one of `metrics`.

- days:

  Number of days, up to the start of the current hour.

- end_time:

  The time to count back from, by default now.

## Value

A data frame with one row per hour: `date` (a Date), `hour` (0 to 23)
and `value`. It has no rows when the server has no readings of the
metric in that time, and is `NULL`, with a message, when the server
cannot be reached.

## Examples

``` r
url <- "http://pip1.crabdance.com:1507/api/v1/query_range"
hourly <- get_hourly(urlq = url, metric = "temperature", days = 7)
head(hourly)
#>         date hour    value
#> 1 2026-12-13   20 24.34946
#> 2 2026-12-13   21 24.93133
#> 3 2026-12-13   22 24.59206
#> 4 2026-12-13   23 24.17465
#> 5 2026-12-14    0 24.39406
#> 6 2026-12-14    1 24.36189
```
