#' cf_metadata_download
#' 
#' @description download basic metadata for different types of CalFlora Data
#'
#' @param what_to_get go to https://api.calflora.org/docs#/ and browse which metadata you want. e.g. if you want to get the full list of column sets (csetId in observations params) then you would do what_to_get = "columnsets"  
#' @param your_calflora_api 
#'
#' @returns a dataframe with the domain info
#' @details
#' this mostly is good for getting the domains for different query/search parameters to use when defining params for actual data download (see data download script below)
#' 
#'
#' @examples
#' calflora_columnsets <- cf_metadata_download("columnsets")
#' calflora_searchPolygons <- cf_metadata_download("searchPolygons")
#' calflora_plantlists <- cf_metadata_download("plantlists")
#' calflora_projects <- cf_metadata_download("projects")

cf_metadata_df <- function(what_to_get, your_calflora_api) {
  # get all saved column sets for our group
  
  dat <- httr2::request(paste("https://api.calflora.org/", what_to_get, sep = "")) |>
    httr2::req_headers(`X-Api-Key` = calflora_api) |>
    httr2::req_perform() |>
    httr2::resp_body_json(simplifyVector = TRUE)
  
  # response <- GET(paste("https://api.calflora.org/", what_to_get, sep = ""), add_headers(`X-Api-Key` = your_calflora_api))
  
  # dat <- fromJSON(content(response, "text", encoding = "UTF-8"), flatten = TRUE)
  return(dat)
}
