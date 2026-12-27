# Daily Pattern module - UI

A server, a sensor and a period to pick, a heatmap of the hourly
averages of that sensor, a column per day and a row per hour, and below
it a typical day: the median of each hour and the range of its middle
half. Each chart has a full screen button (see
`inst/app/www/plot_zoom.js`).

## Usage

``` r
mod_daily_pattern_ui(id, prometheus_url)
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
shiny::fluidPage(golemenviro:::mod_daily_pattern_ui(
  id = "daily_pattern",
  prometheus_url = url
))
#> <div class="container-fluid">
#>   <div class="row">
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container" style="width:600px;">
#>         <label class="control-label" id="daily_pattern-server-label" for="daily_pattern-server">Server</label>
#>         <div>
#>           <select id="daily_pattern-server" class="shiny-input-select"><option value="http://localhost:9090/api/v1/query_range" selected>http://localhost:9090/api/v1/query_range</option></select>
#>           <script type="application/json" data-for="daily_pattern-server" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container">
#>         <label class="control-label" id="daily_pattern-sensor-label" for="daily_pattern-sensor">Sensor</label>
#>         <div>
#>           <select id="daily_pattern-sensor" class="shiny-input-select"><option value="temperature" selected>Temperature</option>
#> <option value="humidity">Humidity</option>
#> <option value="pressure">Pressure</option>
#> <option value="lux">Lux</option>
#> <option value="proximity">Proximity</option>
#> <option value="NH3">NH3</option>
#> <option value="reducing">Reducing</option>
#> <option value="oxidising">Oxidising</option>
#> <option value="PM1">PM1</option>
#> <option value="PM25">PM2.5</option>
#> <option value="PM10">PM10</option></select>
#>           <script type="application/json" data-for="daily_pattern-sensor" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container">
#>         <label class="control-label" id="daily_pattern-days-label" for="daily_pattern-days">Period</label>
#>         <div>
#>           <select id="daily_pattern-days" class="shiny-input-select"><option value="7">1 week</option>
#> <option value="14">2 weeks</option>
#> <option value="30" selected>1 month</option>
#> <option value="91">3 months</option>
#> <option value="182">6 months</option>
#> <option value="365">1 year</option></select>
#>           <script type="application/json" data-for="daily_pattern-days" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>   </div>
#>   <div class="row chart-row">
#>     <div class="plotly-full-screen">
#>       <div class="col-sm-12 sensor-box" style="flex-grow: 1.6;">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="daily_pattern-heatmap" style="width:100%;height:100%;"></div>
#>       </div>
#>       <div class="col-sm-12 sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="daily_pattern-average_day" style="width:100%;height:100%;"></div>
#>       </div>
#>     </div>
#>   </div>
#> </div>
```
