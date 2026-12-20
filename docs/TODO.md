# TODO

## Articles

- `daily-pattern.Rmd` line 30 names the Comfort tab (`R/app_ui.R` line
  109), but the README’s “Tabs” list leaves it out, and DESCRIPTION and
  the help of
  [`run_app()`](https://sedzinfo.github.io/golemenviro/reference/run_app.md)
  (`R/run_app.R` lines 6-9) name only the gauges and the time series.
- `golemenviro.Rmd` line 124 gives `k` of
  [`plot_time_series()`](https://sedzinfo.github.io/golemenviro/reference/plot_time_series.md)
  its default of 30, but the help (`R/fct_plots.R` line 120) says `k`
  “Must be odd for rollmedian”; the function uses
  [`zoo::rollmean()`](https://rdrr.io/pkg/zoo/man/rollmean.html).
- `golemenviro.Rmd` line 111: on a phone (390 px) the note under the
  Reducing gauge is cut off at both sides.
- `daily-pattern.Rmd` lines 79 and 88: on a phone (390 px) the 24 hour
  labels of the typical day overlap, and the title of the comfort chart
  is cut off at both sides and its corner labels “cool and humid” and
  “warm and humid” run together.
- No chart has a caption or alt text: 5 in `golemenviro.Rmd`, 4 in
  `daily-pattern.Rmd`, 2 in `air-quality.Rmd`. plotly widgets ignore
  `fig.alt`, but knitr puts a `fig.cap` under them.
- Output lines of 102 to 182 characters scroll sideways even on a
  laptop: `golemenviro.Rmd` lines 78 and 87
  ([`names()`](https://rdrr.io/r/base/names.html) of the readings) and
  `daily-pattern.Rmd` lines 45 and 65 (`metric_mid`). `code: width: 200`
  in `_pkgdown.yml` sets the width of the output.
- Code style: lines over 80 characters at `golemenviro.Rmd` line 142,
  `daily-pattern.Rmd` lines 57 and 79 and `air-quality.Rmd` lines 101
  and 107; calls without one argument per line at `golemenviro.Rmd`
  lines 41-43
  ([`install.packages()`](https://rdrr.io/r/utils/install.packages.html))
  and `daily-pattern.Rmd` lines 66-69 and 106-110.

## Site
