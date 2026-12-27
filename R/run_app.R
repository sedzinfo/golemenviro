##########################################################################################
# RUN THE PIMORONI ENVIRO APP
##########################################################################################
#' @title Run the Pimoroni Enviro app
#' @description Starts a Shiny app with the readings of Pimoroni Enviro and
#'   Enviro+ sensors exported to Prometheus.
#' @details The app has the following tabs:
#'   \describe{
#'     \item{Current}{A gauge per sensor with its latest reading.}
#'     \item{Time Series}{A chart of one sensor over a period from 6 hours to
#'       1 year, with its moving average and its mean.}
#'     \item{Daily Pattern}{The hourly averages of one sensor as a heatmap, a
#'       column per day and a row per hour, and a typical day.}
#'     \item{Comfort}{The temperature against the humidity of every hour, over
#'       the comfortable ranges.}
#'     \item{Air Quality}{The daily averages of PM2.5 and PM10 against the
#'       guidelines of the World Health Organization.}
#'     \item{About}{What each tab shows, what the sensors measure and how to
#'       read their numbers.}
#'   }
#'   The app has a dark mode, switched by the button at the right of the navbar.
#' @param prometheus_url character vector of Prometheus query_range urls, one
#'   per device, such as "http://pip1.crabdance.com:1507/api/v1/query_range"
#' @param timezone time zone the readings are shown in, while the app runs
#' @param analytics `TRUE` to add Google Analytics, through the cookie banner
#'   shared with the sites of sedzinfo.github.io, which loads it only after the
#'   visitor accepts; meant for the public deployment (see `app.R`), off by
#'   default, so that running the app yourself sends nothing
#' @param onStart,options,enableBookmarking,uiPattern passed to
#'   [shiny::shinyApp()]
#' @param ... further options passed to [golem::with_golem_options()]
#' @return [shiny::shinyApp()] object, which opens the app in the browser when
#'   printed, or when `run_app()` is called at the console
#' @importFrom shiny shinyApp
#' @importFrom golem with_golem_options
#' @export
#' @examples
#' if (interactive()) {
#'   run_app(prometheus_url = c(
#'     "http://pip1.crabdance.com:1507/api/v1/query_range",
#'     "http://pip1.crabdance.com:1505/api/v1/query_range"
#'   ))
#' }
run_app <- function(prometheus_url,
                    timezone = "Europe/Bucharest",
                    analytics = FALSE,
                    onStart = NULL,
                    options = list(),
                    enableBookmarking = NULL,
                    uiPattern = "/",
                    ...) {
  app <- golem::with_golem_options(
    app = shinyApp(
      # shiny calls the ui function with the request only, so analytics is passed in here
      ui = function(request) app_ui(request = request, analytics = analytics),
      server = app_server,
      onStart = function() {
        # for this app run only: times in the time zone of the data, and small values in full
        old_options <- base::options(scipen = 999)
        old_tz <- Sys.getenv("TZ", unset = NA)
        Sys.setenv(TZ = timezone)
        onStop(function() {
          base::options(old_options)
          if (is.na(old_tz)) Sys.unsetenv("TZ") else Sys.setenv(TZ = old_tz)
        })
        if (!is.null(onStart)) onStart()
      },
      options = options,
      enableBookmarking = enableBookmarking,
      uiPattern = uiPattern
    ),
    golem_opts = list(prometheus_url = prometheus_url, ...)
  )
  return(app)
}
