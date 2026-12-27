# TODO

## App

- [`get_hourly()`](https://sedzinfo.github.io/golemenviro/reference/get_hourly.md)
  returns an hour too many, such as 721 hours for 30 days: its query
  starts at the start of the period (`R/fct_data.R` line 203), and the
  average that Prometheus gives at that time is of the hour before it.
  The Comfort tab counts that hour too;
  [`get_daily()`](https://sedzinfo.github.io/golemenviro/reference/get_daily.md)
  leaves it out, with the rest of that day. Starting the query an hour
  later fixes it, but then, when the clocks go back in the period, the
  first day of
  [`get_daily()`](https://sedzinfo.github.io/golemenviro/reference/get_daily.md)
  loses its first hour.
- `inst/app/www/custom.css` lines 201-204 make the title of the Comfort
  chart smaller on a phone. The title is on two lines now and fits
  without them: delete them?
