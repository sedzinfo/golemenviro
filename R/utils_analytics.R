##########################################################################################
#
##########################################################################################
#' Address of the cookie banner shared by the sites of sedzinfo.github.io
#'
#' @noRd
#' @examples
#' \dontrun{
#' consent_script
#' }
consent_script <- "https://sedzinfo.github.io/consent.js"
##########################################################################################
#
##########################################################################################
#' Address of the files shared by the Shiny apps, on sedzinfo.github.io
#'
#' The scripts and stylesheets that several apps use (the Google Analytics events, the
#' stylesheet of the apps, the dark mode) are kept once,
#' in the shiny folder of the sedzinfo.github.io repository, and each app loads
#' them from there: a fix reaches every app without deploying it again.
#'
#' @noRd
#' @examples
#' \dontrun{
#' shared_url
#' paste0(shared_url, "apps.css")
#' }
shared_url <- "https://sedzinfo.github.io/shiny/"
##########################################################################################
#
##########################################################################################
#' The stylesheet shared by the Shiny apps
#'
#' \code{https://sedzinfo.github.io/shiny/apps.css}, as a link for the head of the page, before
#' the app's own stylesheets. Shiny puts the head after the stylesheets of Bootstrap and of the
#' inputs, so the page loads those, then this, then the app's own, which can override it.
#'
#' @noRd
#' @examples
#' \dontrun{
#' # a link tag for the head of the page
#' shared_css()
#' }
shared_css <- function() {
  tags$link(rel = "stylesheet", href = paste0(shared_url, "apps.css"))
}
##########################################################################################
#
##########################################################################################
#' Google Analytics for the public deployment
#'
#' Loads the cookie banner shared with the sites of sedzinfo.github.io, which
#' loads Google Analytics only after the visitor accepts, and the script shared
#' by the apps that reports the tabs as pages (`analytics.js`). The banner is
#' styled with the classes of Bootstrap 5, the Bootstrap of the page.
#'
#' @return A `tagList` for the head of the page.
#'
#' @noRd
#'
#' @examples
#' golemenviro:::analytics_resources()
analytics_resources <- function() {
  tagList(
    tags$script(src = consent_script, defer = NA),
    tags$script(src = paste0(shared_url, "analytics.js"))
  )
}
##########################################################################################
#
##########################################################################################
#' Footer with the links of the cookie banner
#'
#' "Cookie settings" opens the banner again, so that visitors can change their
#' choice at any time, as the privacy note promises; "Privacy" opens that
#' note. Bootstrap's classes center the links in small text, and `custom.css`
#' places the footer just under the window (`analytics-footer`).
#'
#' @return A `div` for the bottom of the page.
#'
#' @noRd
#'
#' @examples
#' golemenviro:::analytics_footer()
analytics_footer <- function() {
  div(
    class = "analytics-footer text-center small py-2",
    tags$a(href = "#cookie-settings", "Cookie settings"),
    HTML(" &middot; "),
    tags$a(href = "https://sedzinfo.github.io/privacy.html", "Privacy")
  )
}
