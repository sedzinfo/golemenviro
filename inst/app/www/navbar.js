// On phones the tabs are in the menu of the collapsed navbar (collapsible in app_ui()): the menu
// closes once a tab is chosen, so that the tab shows at once (Bootstrap leaves it open). Bootstrap 5
// marks the open menu with the show class (.in, of Bootstrap 3, is kept for bslib's compatibility
// classes) and closes it with its Collapse component
$(document).on('click', '.navbar-collapse.show a[data-bs-toggle="tab"], .navbar-collapse.in a[data-bs-toggle="tab"]', function() {
  bootstrap.Collapse.getOrCreateInstance($(this).closest('.navbar-collapse')[0]).hide();
});
