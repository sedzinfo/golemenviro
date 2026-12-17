# Current module - server

Downloads the readings of the last 7 days when the server changes and
every 5 minutes, and renders a gauge with the latest reading of each
sensor. The gauges of the sensors the device does not have stay empty,
and when the server cannot be reached the gauges say so. The time of the
last reading turns red when it is more than 30 minutes old, as the
device may then be offline.

## Usage

``` r
mod_current_server(id)
```

## Arguments

- id:

  Character. Module namespace id, must match the id used in
  [`mod_current_ui()`](https://sedzinfo.github.io/golemenviro/reference/mod_current_ui.md).

## Value

None. Called for its side effect of registering the module server.

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own, without the styles of the app
url <- "http://pip1.crabdance.com:1507/api/v1/query_range"
ui <- shiny::fluidPage(
  golemenviro:::mod_current_ui(id = "current", prometheus_url = url)
)
server <- function(input, output, session) {
  golemenviro:::mod_current_server(id = "current")
}
shiny::shinyApp(ui = ui, server = server)
}
```
