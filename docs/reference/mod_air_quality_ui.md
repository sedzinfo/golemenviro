# Air Quality module - UI

A server and a period to pick, the number of days of the period above
the guideline of the World Health Organization for the average of a day,
for PM2.5 and PM10, and a bar chart of their daily averages, each with a
full screen button (see `inst/app/www/plot_zoom.js`).

## Usage

``` r
mod_air_quality_ui(id, prometheus_url)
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
  golemenviro:::mod_air_quality_ui(id = "air_quality", prometheus_url = url)
)
#> <div class="container-fluid">
#>   <div class="row">
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container" style="width:600px;">
#>         <label class="control-label" id="air_quality-server-label" for="air_quality-server">Server</label>
#>         <div>
#>           <select id="air_quality-server" class="shiny-input-select"><option value="http://localhost:9090/api/v1/query_range" selected>http://localhost:9090/api/v1/query_range</option></select>
#>           <script type="application/json" data-for="air_quality-server" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container">
#>         <label class="control-label" id="air_quality-days-label" for="air_quality-days">Period</label>
#>         <div>
#>           <select id="air_quality-days" class="shiny-input-select"><option value="30" selected>1 month</option>
#> <option value="91">3 months</option>
#> <option value="182">6 months</option>
#> <option value="365">1 year</option></select>
#>           <script type="application/json" data-for="air_quality-days" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>   </div>
#>   <div class="row chart-row">
#>     <div class="plotly-full-screen">
#>       <div class="col-sm-12 sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="air_quality-plot_pm25" style="width:100%;height:100%;"></div>
#>       </div>
#>       <div class="col-sm-12 sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="air_quality-plot_pm10" style="width:100%;height:100%;"></div>
#>       </div>
#>     </div>
#>   </div>
#>   <div class="row aq-tiles">
#>     <div class="col-sm-6">
#>       <div class="sensor-box">
#>         <div id="air_quality-summary_pm25" class="shiny-html-output"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-6">
#>       <div class="sensor-box">
#>         <div id="air_quality-summary_pm10" class="shiny-html-output"></div>
#>       </div>
#>     </div>
#>   </div>
#> </div>
```
