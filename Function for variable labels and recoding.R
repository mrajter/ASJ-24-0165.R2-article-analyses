

#' Convert variable to labelled form
#'
#' Converts variable to a labelled (sjlabelled) format with optional variable and value labels
#' @param vari variable to transform
#' @param label variable label
#' @param val_labs value lavbela as vector for sjlabelled::set_labels function. E.g. c(`1` = "independent", `4` = "severe dependency") 
#'
#' @return
#' @export
#'
#' @examples
var_to_labelled <- function(vari, label = FALSE, val_labs = NULL) {
  vari <- sjlabelled::as_labelled(vari)
  if (label != FALSE) {
    vari <- sjlabelled::set_label(vari, label)
  }
  if (is.null(val_labs)== FALSE) {
    vari <- sjlabelled::set_labels(vari, labels=val_labs)
  }
  return(vari)
}
#a=c(1,2,3)
#a=var_to_labelled(a, "vjeverica", c(`1`="hrčak", `2`="pas", `3`="gušter"))