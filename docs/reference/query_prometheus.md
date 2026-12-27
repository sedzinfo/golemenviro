# Query one metric from Prometheus

Query one metric from Prometheus

## Usage

``` r
query_prometheus(urlq, metric, start_time, end_time, step, average = FALSE)
```

## Arguments

- urlq:

  Prometheus query_range url.

- metric:

  Name of the metric, one of `metrics`.

- start_time, end_time:

  Start and end time, in UTC, in this format: "2025-01-31T11:48:08Z".

- step:

  Time between two readings, such as "10m".

- average:

  `TRUE` for the average of the readings over each step, instead of the
  single reading at each point in time.

## Value

The `values` of the result: one matrix of times and values per series of
the metric, or `NULL` when the answer cannot be read. An error when the
server cannot be reached, takes longer than 15 seconds or answers with
an error.

## Examples

``` r
# in try(), as it stops with an error when the server cannot be reached
try(golemenviro:::query_prometheus(
  urlq = "http://pip1.crabdance.com:1507/api/v1/query_range",
  metric = "temperature",
  start_time = format(Sys.time() - 3600, "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"),
  end_time = format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"),
  step = "10m"
))
#> [[1]]
#>      [,1]         [,2]                
#> [1,] "1798376667" "24.950695357076825"
#> [2,] "1798377267" "24.990593248661412"
#> [3,] "1798377867" "24.970960950546782"
#> [4,] "1798378467" "25.020675004250734"
#> [5,] "1798379067" "24.91079748354116" 
#> [6,] "1798379667" "24.99154319868103" 
#> [7,] "1798380267" "24.878815867787125"
#> 
```
