# Current module - UI

A server picker, the time of the last reading, and a gauge with the
latest reading of each sensor.

## Usage

``` r
mod_current_ui(id, prometheus_url)
```

## Arguments

- id:

  Character. Module namespace id.

- prometheus_url:

  Character vector of Prometheus urls to choose from.

## Value

A `tagList` of Shiny UI elements.

## Examples

``` r
if (FALSE) { # \dontrun{
url <- "http://pip1.crabdance.com:1507/api/v1/query_range"
shiny::fluidPage(
  golemenviro:::mod_current_ui(id = "current", prometheus_url = url)
)
} # }
```
