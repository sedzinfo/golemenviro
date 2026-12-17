# Time Series module - UI

A server, a sensor and a period to pick (6 hours to 1 year), in the
order of the Daily Pattern tab, and a chart of that sensor, with a full
screen button (see `inst/app/www/plot_zoom.js`).

## Usage

``` r
mod_timeseries_ui(id, prometheus_url)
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
url <- "http://pip1.crabdance.com:1507/api/v1/query_range"
shiny::fluidPage(
  golemenviro:::mod_timeseries_ui(id = "timeseries", prometheus_url = url)
)
#> <div class="container-fluid">
#>   <div class="row">
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container" style="width:600px;">
#>         <label class="control-label" id="timeseries-server_timeseries-label" for="timeseries-server_timeseries">Server</label>
#>         <div>
#>           <select id="timeseries-server_timeseries" class="shiny-input-select"><option value="http://pip1.crabdance.com:1507/api/v1/query_range" selected>http://pip1.crabdance.com:1507/api/v1/query_range</option></select>
#>           <script type="application/json" data-for="timeseries-server_timeseries" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container">
#>         <label class="control-label" id="timeseries-sensor-label" for="timeseries-sensor">Sensor</label>
#>         <div>
#>           <select id="timeseries-sensor" class="shiny-input-select"><option value="temperature" selected>Temperature</option>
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
#>           <script type="application/json" data-for="timeseries-sensor" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="form-group shiny-input-container">
#>         <label class="control-label" id="timeseries-days-label" for="timeseries-days">Period</label>
#>         <div>
#>           <select id="timeseries-days" class="shiny-input-select"><option value="0.25">6 hours</option>
#> <option value="0.5">12 hours</option>
#> <option value="1">24 hours</option>
#> <option value="3">3 days</option>
#> <option value="7" selected>1 week</option>
#> <option value="14">2 weeks</option>
#> <option value="30">1 month</option>
#> <option value="90">3 months</option>
#> <option value="180">6 months</option>
#> <option value="270">9 months</option>
#> <option value="365">1 year</option></select>
#>           <script type="application/json" data-for="timeseries-days" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>   </div>
#>   <div class="row chart-row">
#>     <div class="plotly-full-screen">
#>       <div class="col-sm-12 sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="timeseries-plot" style="width:100%;height:100%;"></div>
#>       </div>
#>     </div>
#>   </div>
#> </div>
```
