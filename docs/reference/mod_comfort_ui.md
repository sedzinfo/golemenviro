# Comfort module - UI

A server and a period to pick, a chart of the temperature against the
humidity of every hour of the period over the comfortable ranges (see
[`plot_comfort()`](https://sedzinfo.github.io/golemenviro/reference/plot_comfort.md)),
and under it the shares of the hours that were too warm, too cool, too
dry or too humid. The chart has a full screen button (see
`inst/app/www/plot_zoom.js`).

## Usage

``` r
mod_comfort_ui(id, prometheus_url)
```

## Arguments

- id:

  Character. Module namespace id.

- prometheus_url:

  Prometheus query_range urls to choose from.

## Value

A `tagList` of Shiny UI elements.

## Examples

``` r
url <- "http://localhost:9090/api/v1/query_range"
shiny::fluidPage(
  golemenviro:::mod_comfort_ui(id = "comfort", prometheus_url = url)
)
#> <div class="container-fluid">
#>   <div class="row">
#>     <div class="col-sm-8">
#>       <div class="form-group shiny-input-container" style="width:600px;">
#>         <label class="control-label" id="comfort-server-label" for="comfort-server">Server</label>
#>         <div>
#>           <select id="comfort-server" class="shiny-input-select"><option value="http://localhost:9090/api/v1/query_range" selected>http://localhost:9090/api/v1/query_range</option></select>
#>           <script type="application/json" data-for="comfort-server" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container">
#>         <label class="control-label" id="comfort-days-label" for="comfort-days">Period</label>
#>         <div>
#>           <select id="comfort-days" class="shiny-input-select"><option value="7">1 week</option>
#> <option value="14">2 weeks</option>
#> <option value="30" selected>1 month</option>
#> <option value="91">3 months</option>
#> <option value="182">6 months</option>
#> <option value="365">1 year</option></select>
#>           <script type="application/json" data-for="comfort-days" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>   </div>
#>   <div class="row chart-row">
#>     <div class="plotly-full-screen">
#>       <div class="col-sm-12 sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="comfort-comfort" style="width:100%;height:100%;"></div>
#>       </div>
#>     </div>
#>   </div>
#>   <div class="row">
#>     <div class="col-sm-12">
#>       <div id="comfort-summary" class="shiny-html-output"></div>
#>     </div>
#>   </div>
#> </div>
```
