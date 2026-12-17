# Comfort module - server

Downloads the hourly averages of temperature and humidity and draws them
against the comfortable ranges, or says why it cannot: the server cannot
be reached, or it has no readings of one of the two in that period.

## Usage

``` r
mod_comfort_server(id, dark_mode)
```

## Arguments

- id:

  Character. Module namespace id, must match the id used in
  [`mod_comfort_ui()`](https://sedzinfo.github.io/golemenviro/reference/mod_comfort_ui.md).

- dark_mode:

  Reactive returning `"light"` or `"dark"`, the mode of the app, for the
  colors of the chart.

## Value

None. Called for its side effect of registering the module server.

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own, without the styles of the app
url <- "http://pip1.crabdance.com:1507/api/v1/query_range"
ui <- shiny::fluidPage(
  golemenviro:::mod_comfort_ui(id = "comfort", prometheus_url = url)
)
server <- function(input, output, session) {
  golemenviro:::mod_comfort_server(
    id = "comfort", dark_mode = shiny::reactive("light")
  )
}
shiny::shinyApp(ui = ui, server = server)
}
```
