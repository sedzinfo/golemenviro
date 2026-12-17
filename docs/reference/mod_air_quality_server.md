# Air Quality module - server

Downloads the daily averages of PM2.5 and PM10 when the server or the
period changes, and shows how many days were above the guideline of the
World Health Organization for a day, the average of the period against
the guideline for a year, and the bars of the days. When the server
cannot be reached, or the device has no particle sensor, the tab says
so.

## Usage

``` r
mod_air_quality_server(id, dark_mode)
```

## Arguments

- id:

  Character. Module namespace id, must match the id used in
  [`mod_air_quality_ui()`](https://sedzinfo.github.io/golemenviro/reference/mod_air_quality_ui.md).

- dark_mode:

  Reactive returning `"light"` or `"dark"`, the mode of the app, for the
  colors of the bars.

## Value

None. Called for its side effect of registering the module server.

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own, without the styles of the app
url <- "http://pip1.crabdance.com:1507/api/v1/query_range"
ui <- shiny::fluidPage(
  golemenviro:::mod_air_quality_ui(id = "air_quality", prometheus_url = url)
)
server <- function(input, output, session) {
  golemenviro:::mod_air_quality_server(
    id = "air_quality", dark_mode = shiny::reactive("light")
  )
}
shiny::shinyApp(ui = ui, server = server)
}
```
