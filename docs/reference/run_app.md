# Run the Pimoroni Enviro app

Starts a Shiny app with the readings of Pimoroni Enviro and Enviro+
sensors exported to Prometheus.

## Usage

``` r
run_app(
  prometheus_url,
  timezone = "Europe/Bucharest",
  analytics = FALSE,
  onStart = NULL,
  options = list(),
  enableBookmarking = NULL,
  uiPattern = "/",
  ...
)
```

## Arguments

- prometheus_url:

  character vector of Prometheus query_range urls, one per device, such
  as "http://pip1.crabdance.com:1507/api/v1/query_range"

- timezone:

  time zone the readings are shown in, while the app runs

- analytics:

  `TRUE` to add Google Analytics, through the cookie banner shared with
  the sites of sedzinfo.github.io, which loads it only after the visitor
  accepts; meant for the public deployment (see `app.R`), off by
  default, so that running the app yourself sends nothing

- onStart, options, enableBookmarking, uiPattern:

  passed to
  [`shiny::shinyApp()`](https://rdrr.io/pkg/shiny/man/shinyApp.html)

- ...:

  further options passed to
  [`golem::with_golem_options()`](https://thinkr-open.github.io/golem/reference/with_golem_options.html)

## Value

[`shiny::shinyApp()`](https://rdrr.io/pkg/shiny/man/shinyApp.html)
object, which opens the app in the browser when printed, or when
`run_app()` is called at the console

## Details

The app has the following tabs:

- Current:

  A gauge per sensor with its latest reading.

- Time Series:

  A chart of one sensor over a period from 6 hours to 1 year, with its
  moving average and its mean.

- Daily Pattern:

  The hourly averages of one sensor as a heatmap, a column per day and a
  row per hour, and a typical day.

- Comfort:

  The temperature against the humidity of every hour, over the
  comfortable ranges.

- Air Quality:

  The daily averages of PM2.5 and PM10 against the guidelines of the
  World Health Organization.

- About:

  What each tab shows, what the sensors measure and how to read their
  numbers.

The app has a dark mode, switched by the button at the right of the
navbar.

## Examples

``` r
if (interactive()) {
  run_app(prometheus_url = c(
    "http://pip1.crabdance.com:1507/api/v1/query_range",
    "http://pip1.crabdance.com:1505/api/v1/query_range"
  ))
}
```
