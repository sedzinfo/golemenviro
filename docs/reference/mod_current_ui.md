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
url <- "http://pip1.crabdance.com:1507/api/v1/query_range"
shiny::fluidPage(
  golemenviro:::mod_current_ui(id = "current", prometheus_url = url)
)
#> <div class="container-fluid">
#>   <div class="row">
#>     <div class="col-sm-8">
#>       <div class="form-group shiny-input-container" style="width:600px;">
#>         <label class="control-label" id="current-server_gauge-label" for="current-server_gauge">Server</label>
#>         <div>
#>           <select id="current-server_gauge" class="shiny-input-select"><option value="http://pip1.crabdance.com:1507/api/v1/query_range" selected>http://pip1.crabdance.com:1507/api/v1/query_range</option></select>
#>           <script type="application/json" data-for="current-server_gauge" data-nonempty="">{"plugins":["selectize-plugin-a11y"]}</script>
#>         </div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div id="current-last_date" class="shiny-html-output"></div>
#>     </div>
#>   </div>
#>   <div class="row">
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="current-gauge_temperature" style="width:100%;height:400px;"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="current-gauge_humidity" style="width:100%;height:400px;"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="current-gauge_pressure" style="width:100%;height:400px;"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div id="current-gauge_nh3" class="shiny-html-output"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div id="current-gauge_reducing" class="shiny-html-output"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div id="current-gauge_oxidising" class="shiny-html-output"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div id="current-gauge_pm1" class="shiny-html-output"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div id="current-gauge_pm25" class="shiny-html-output"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div id="current-gauge_pm10" class="shiny-html-output"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="current-gauge_lux" style="width:100%;height:400px;"></div>
#>       </div>
#>     </div>
#>     <div class="col-sm-4">
#>       <div class="sensor-box">
#>         <div class="plotly html-widget html-widget-output shiny-report-size shiny-report-theme html-fill-item" id="current-gauge_proximity" style="width:100%;height:400px;"></div>
#>       </div>
#>     </div>
#>   </div>
#> </div>
```
