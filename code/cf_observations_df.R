



#' cf_observations_df
#' 
#' @description
#' Download observations from CalFlora via API.
#' 
#'
#' @param params query parameters defined as a list. see examples below
#' @param your_calflora_api the API key assigned to you by CalFlora administrators 
#'
#' @returns a data frame
#' 
#' @details
#' API download is limited to 2000 records. If you are trying to download more data you'll need to specify additional query parameters with param to download in chunks, then combine those chunks after download
#' 
#'
#' @examples
#' observations <- cf_observations_df(params <- list(
#' csetId = "b" # "basic" column set ID
#' )) 
#' 
#' # can define a list of parameters outside the function
#' my_params <- list( #bounds = mgp_bbox,
#' shapeId = "rs1515", # this is the shape ID for the MGP polygon, which was uploaded to CalFlora via calflora.org
#' dateAfter = "1960-01-01",
#' dateBefore = as.character(Sys.Date()),
#' csetId = "ACR-WT", # column set ID
#' projectIds = "pr940"
#' )
#' observations <- cf_observations_df(params = my_params)
cf_observations_df <- function(params, your_calflora_api) {
  resp <- httr2::request("https://api.calflora.org/observations") |>
    httr2::req_headers(
      `X-Api-Key` = calflora_api
    ) |>
    httr2::req_url_query(!!!params) |>
    httr2::req_perform() |>
    httr2::resp_body_json(simplifyVector = TRUE)
}




