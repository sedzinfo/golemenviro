# About module - UI

What each tab shows, what the sensors measure and how to read their
numbers, from
[`about_text()`](https://sedzinfo.github.io/golemenviro/reference/about_text.md).

## Usage

``` r
mod_about_ui(id)
```

## Arguments

- id:

  Character. Module namespace id.

## Value

A `div` of Shiny UI elements.

## Examples

``` r
shiny::fluidPage(golemenviro:::mod_about_ui(id = "about"))
#> <div class="container-fluid">
#>   <div class="about"><p>This app shows the readings of Pimoroni Enviro and Enviro+ sensor boards on a Raspberry Pi, as their Prometheus servers keep them. Each server in the Server box at the top of a tab is one device. Times are in Europe/Athens.</p>
#> <p><strong>On this page:</strong> <a href="#about-current">Current</a> · <a href="#about-timeseries">Time Series</a> · <a href="#about-pattern">Daily Pattern</a> · <a href="#about-comfort">Comfort</a> · <a href="#about-airquality">Air Quality</a> · <a href="#about-sensors">The sensors</a> · <a href="#about-data">Data</a></p>
#> <h3 id="about-current">Current</h3>
#> <p>A gauge per sensor with its last reading. <strong>Last reading</strong> above them says when it was taken; it turns red when it is more than 30 minutes old, as the device may have stopped sending. The gauges are updated every 5 minutes while the page is open.</p>
#> <ul>
#> <li>The <strong>big number</strong> is the last reading. The small one under it is its difference from the reference point, the thin line across the gauge.</li>
#> <li>The <strong>green band</strong> is a comfortable or recommended range: 20–25 °C, 40–60% humidity, 1,010–1,015 hPa and 1,000–1,500 lux. For particles it is the 24-hour guideline of the World Health Organization (2021): up to 15 µg/m³ for PM2.5, and for PM1, which has no guideline of its own, and up to 45 µg/m³ for PM10. The guidelines are for 24-hour averages, so a single reading above them, such as while cooking, is not yet a breach; the Air Quality tab compares the averages of whole days with them.</li>
#> <li><strong>Proximity and the three gases</strong> have no fixed scale: their gauges cover the last 7 days, from the lowest reading minus one standard deviation to the highest plus one. The green band is the mean ± one standard deviation and the reference point is the mean, so a reading in the band is usual for that device and one outside it is not.</li>
#> </ul>
#> <h3 id="about-timeseries">Time Series</h3>
#> <p>A chart of the sensor you pick over the period you pick, with about 1,000 points: for 1 week a point every 10 minutes. The readings of all the sensors are downloaded together, so picking another sensor draws it straight away. Up to 1 month, each point is the reading at that moment; from 3 months on, the points are 2 or more hours apart and each is the average of the readings in its step, so short spikes are averaged away.</p>
#> <ul>
#> <li><strong>Smoothing</strong> is the mean of 30 points centered on each point: about 5 hours for 1 week, 11 days for 1 year.</li>
#> <li><strong>Mean</strong> is the mean of the whole period.</li>
#> <li>The <strong>summary</strong> on the right gives the last reading, the mean (μ), the minimum and maximum, the standard deviation (σ), how far readings typically are from the mean, the range (maximum − minimum), and the first and last day.</li>
#> <li>The button at the bottom right of the chart shows it full screen.</li>
#> </ul>
#> <h3 id="about-pattern">Daily Pattern</h3>
#> <p>What repeats every day, for one sensor over the period you pick.</p>
#> <ul>
#> <li>The <strong>heatmap</strong> has a column per day and a row per hour, midnight at the top. Each cell is the average of the readings in that hour: darker for higher values on a light page, brighter on a dark one. Habits show as horizontal bands, such as the heating coming on at the same hour, humidity after a morning shower, or particles when someone cooks; a change from one column to the next shows when a pattern started or stopped. The colors stop at the 2nd and 98th percentiles of the period, so that a few spikes do not wash out the rest; hover over a cell for its exact value.</li>
#> <li><strong>A typical day</strong>, under it, gives for each hour the median of that hour over all the days (the line) and the middle half of the days, between the 25th and 75th percentiles (the band). A narrow band means that hour is much the same every day; a wide one, that it varies.</li>
#> <li>The button at the bottom right of each chart shows it full screen.</li>
#> </ul>
#> <p>The hours are in Europe/Athens. On the days the clocks change, one hour is missing or holds the average of two.</p>
#> <h3 id="about-comfort">Comfort</h3>
#> <p>How comfortable the room was, from temperature and humidity together, over the period you pick.</p>
#> <ul>
#> <li>Each <strong>point</strong> is one hour, at its average temperature (across) and humidity (up), colored by the hour of the day: dark blue at night, orange in the morning, yellow at midday, red in the evening. Hover over a point for its day, hour and readings.</li>
#> <li>The <strong>green box</strong> is the comfort zone, the same ranges as the green bands of the Current tab: 20–25 °C and 40–60% humidity. The title says how many of the hours fell inside it.</li>
#> <li>The <strong>corners</strong> name what lies that way. Points to the right are too warm (ventilate or cool), to the left too cool (heat); points below are too dry (a humidifier, or plants), above too humid (ventilate, or a dehumidifier).</li>
#> <li>The line under the chart gives the share of the hours that were too warm, too cool, too dry or too humid; an hour can be both too warm and too dry.</li>
#> <li>Only the hours with both readings count. The button at the bottom right of the chart shows it full screen.</li>
#> </ul>
#> <h3 id="about-airquality">Air Quality</h3>
#> <p>How the particles compare with the air quality guidelines of the World Health Organization (2021), which are set for the averages of whole days and years, not for single readings.</p>
#> <ul>
#> <li>Each <strong>bar</strong> is the average of one day, midnight to midnight, of PM2.5 or PM10, and the dashed line is the guideline for a day: 15 µg/m³ for PM2.5 and 45 µg/m³ for PM10. A day counts only when the device sent readings in at least 18 of its hours (75%), as in the usual rules for daily averages; today, still running, is left out.</li>
#> <li>The <strong>big number</strong> above each chart counts the days above that guideline. The guideline is the 99th percentile of the days of a year, so it allows 3 to 4 such days in a year.</li>
#> <li>The <strong>average of the period</strong> is set against the guideline for a year: 5 µg/m³ for PM2.5 and 15 µg/m³ for PM10. That guideline is for the average of a whole year, so for a shorter period it is only a pointer, as winters and summers differ.</li>
#> <li>The guidelines are written for the air outdoors. Indoors they are the usual yardstick too, and cooking, candles and smoke raise the particles there.</li>
#> <li>PM1 has no guideline and is left out. A device without a particle sensor sends readings that never change, and the tab says so.</li>
#> <li>The button at the bottom right of each chart shows it full screen.</li>
#> </ul>
#> <h3 id="about-sensors">The sensors</h3>
#> <table>
#> <thead>
#> <tr>
#> <th>Sensor</th>
#> <th>What it measures</th>
#> <th>Unit</th>
#> </tr>
#> </thead>
#> <tbody>
#> <tr>
#> <td>Temperature</td>
#> <td>The temperature of the air at the board (BME280)</td>
#> <td>°C</td>
#> </tr>
#> <tr>
#> <td>Humidity</td>
#> <td>The relative humidity (BME280)</td>
#> <td>%</td>
#> </tr>
#> <tr>
#> <td>Pressure</td>
#> <td>The air pressure where the device is (BME280)</td>
#> <td>hPa</td>
#> </tr>
#> <tr>
#> <td>Lux</td>
#> <td>The light that reaches the sensor (LTR-559)</td>
#> <td>lux</td>
#> </tr>
#> <tr>
#> <td>Proximity</td>
#> <td>The infrared light reflected back by something close to the sensor (LTR-559): higher is closer</td>
#> <td>none</td>
#> </tr>
#> <tr>
#> <td>Reducing, Oxidising, NH3</td>
#> <td>The resistance of the three channels of the gas sensor (MiCS-6814), Enviro+ only</td>
#> <td>Ohms</td>
#> </tr>
#> <tr>
#> <td>PM1, PM2.5, PM10</td>
#> <td>The mass of the particles smaller than 1, 2.5 and 10 micrometers in a cubic meter of air (PMS5003), Enviro+ with the particulate sensor only</td>
#> <td>µg/m³</td>
#> </tr>
#> </tbody>
#> </table>
#> <p>Some of these numbers need more than a unit:</p>
#> <ul>
#> <li><strong>Temperature</strong>: on an Enviro+ the sensor sits close to the Raspberry Pi, whose heat makes it read high. The exporter corrects for it when started with <code>--factor</code>, by taking off a share of the difference between the temperature of the processor and that of the sensor. As humidity is relative to temperature, a sensor warmer than the room also reads the humidity low.</li>
#> <li><strong>Pressure</strong> is measured where the device is, not reduced to sea level as in weather reports, so it reads about 12 hPa lower for every 100 meters of altitude. The green band of its gauge, around 1,013 hPa, is the average at sea level.</li>
#> <li><strong>The gases are not concentrations.</strong> The gas sensor has three metal-oxide channels whose resistance changes with the gases around them. The resistance of the reducing channel (mostly carbon monoxide, also hydrogen, ethanol and hydrocarbons) and of the NH3 channel (mostly ammonia) <strong>drops</strong> when there is more of their gases; that of the oxidising channel (mostly nitrogen dioxide) <strong>rises</strong>. The values also drift with temperature, humidity and the age of the sensor, and need some time to settle after the device starts, so compare a channel with its own recent readings, as the gauges do, not with another device or with a fixed number.</li>
#> <li><strong>Particles</strong>: PM10 includes PM2.5, which includes PM1, so PM10 is at least PM2.5, and PM2.5 at least PM1. The World Health Organization's guidelines are 15 µg/m³ for PM2.5 and 45 µg/m³ for PM10 as 24-hour averages, and 5 and 15 µg/m³ as yearly averages.</li>
#> <li><strong>Lux</strong> depends on where the device faces: indoor lighting gives a few hundred lux, daylight through a window thousands.</li>
#> </ul>
#> <h3 id="about-data">Data</h3>
#> <ul>
#> <li>Each device runs <a href="https://github.com/tijmenvandenbrink/enviroplus_exporter">enviroplus_exporter</a>, which reads the sensors, and a Prometheus server that collects and keeps the readings. The app asks the server you pick for the readings of the period shown.</li>
#> <li>An Enviro, unlike the Enviro+, has no gas or particle sensors; its exporter then sends values that never change, and the app leaves those sensors out.</li>
#> <li>When a server cannot be reached, its gauges and charts say so instead of showing an error.</li>
#> </ul>
#> </div>
#> </div>
```
