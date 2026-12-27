# golemenviro (development version)

## Breaking changes

* Exported functions were renamed to follow the naming rules, and the old names are gone:
  * `pimoroni()` -> `run_app()`, the name golem apps use
  * `app_time_zone()` -> `get_app_time_zone()`
  * `comfort_summary()` -> `compute_comfort_summary()`

## Bug fixes and smaller changes

* The charts fit a phone: `plot_average_day()` leaves out the hours whose labels would run into each other, the title and the corner labels of `plot_comfort()` are on two lines, and the notes under the gauges of `plot_gauge()` are in shorter lines.

# golemenviro 0.1.0

* First version: a 'shiny' app, started with `pimoroni()`, that shows the readings of Pimoroni Enviro and Enviro+ sensor boards collected by 'Prometheus' servers, one server per device, picked in each tab.
* Tabs:
  * **Current** shows a gauge with the last reading of each sensor, updated every 5 minutes, and the time of that reading, in red when it is more than 30 minutes old.
  * **Time Series** charts one sensor over 6 hours to 1 year, with a moving average and a summary.
  * **Daily Pattern** shows the hourly averages of one sensor as a heatmap, a column per day and a row per hour, and a typical day: the median of each hour and the range of its middle half.
  * **Comfort** plots the temperature against the humidity of every hour over the comfortable ranges, and says what share of the hours was too warm, too cool, too dry or too humid.
  * **Air Quality** shows the daily averages of PM2.5 and PM10 against the guidelines of the World Health Organization, with the number of days above them and the average of the period.
  * **About** explains what each tab shows, what the sensors measure and how to read their numbers.
* When a server cannot be reached, or a device does not have a sensor, the tabs say so instead of showing an error.
* The data and charts can be used directly from R: `get_data()`, `get_hourly()`, `get_daily()`, `plot_gauge()`, `plot_time_series()`, `plot_daily_pattern()`, `plot_average_day()`, `plot_comfort()`, `comfort_summary()` and `plot_daily_means()`.
* The app has a Bootstrap 5 theme and a dark mode, switched by the button at the right of the navbar. The charts of the Time Series, Daily Pattern, Comfort and Air Quality tabs have a full screen button, and on phones the tabs fold into a menu.
* `pimoroni(analytics = TRUE)` adds Google Analytics, through the cookie banner of the sedzinfo.github.io sites, which loads it only after the visitor accepts. It is off by default and on in `app.R`, the file used to deploy the app on Posit Connect Cloud.
