



library(tidyverse)
library(here)
library(httr)
library(jsonlite)
library(sf)

source("C:/Users/ScottJennings/OneDrive - Audubon Canyon Ranch/Projects/general_data_sources/calflora_api_key.R")

mgp_bbox = "-122.69,37.94,-122.67,37.92"  # xmin,ymax,xmax,ymin; upper left, lower right




#data_dir <- here("data")
#dir.create(data_dir, recursive = TRUE, showWarnings = FALSE)

#calflora_zip <- file.path(data_dir, "calflora_observations.zip")

#download.file(
#  url = "https://www.calflora.org/downloads/observations_dwca.zip",
#  destfile = calflora_zip,
#  mode = "wb"
#)


## get all saved polygons for our group

response_polys <- GET(
  "https://api.calflora.org/searchPolygons",
  add_headers(`X-Api-Key` = calflora_api)
)

dat_polys <- fromJSON(
  content(response_polys, "text", encoding = "UTF-8"),
  flatten = TRUE
)


## get all saved projects for our group

response_projects <- GET(
  "https://api.calflora.org/projects",
  add_headers(`X-Api-Key` = calflora_api)
)

dat_projects <- fromJSON(
  content(response_projects, "text", encoding = "UTF-8"),
  flatten = TRUE
)


# get all saved plant lists for our group

response_plantlists <- GET(
  "https://api.calflora.org/plantlists",
  add_headers(`X-Api-Key` = calflora_api)
)

dat_plantlists <- fromJSON(
  content(response_plantlists, "text", encoding = "UTF-8"),
  flatten = TRUE
)



# get all saved column sets for our group

response_columnsets <- GET(
  "https://api.calflora.org/columnsets",
  add_headers(`X-Api-Key` = calflora_api)
)

dat_columnsets <- fromJSON(
  content(response_columnsets, "text", encoding = "UTF-8"),
  flatten = TRUE
)


#' get_basic_metadata
#' 
#' get basic metadata for different types of CalFlora Data
#'
#' @param what_to_get go to https://api.calflora.org/docs#/ and browse which metadata you want. e.g. if you want to get the full list of column sets (csetId in observations params) then you would do what_to_get = "columnsets"  
#'
#' @returns a dataframe with the domain info
#' @details
#' this mostly is good for getting the domains for different query/search parameters to use when defining params for actual data download (see data download script below)
#' 
#'
#' @examples
get_basic_metadata <- function(what_to_get, your_calflora_api) {
  # get all saved column sets for our group
  
  response <- GET(
    paste("https://api.calflora.org/", what_to_get, sep = ""),
    add_headers(`X-Api-Key` = your_calflora_api)
  )
  
  dat <- fromJSON(
    content(response, "text", encoding = "UTF-8"),
    flatten = TRUE
  )
  return(dat)
}



calflora_columnsets <- get_basic_metadata("columnsets")
calflora_searchPolygons <- get_basic_metadata("searchPolygons")



# csetId = ID for specific set of columns. need to be in group observations to get column set ID. 291 is the ID Henry was using in his API call. default if this is left blank is their "Basic" column set
# I think these are the column sets Henry saved for the group:
# 316 = all columns
# b = Basic data
# 245 = MGP-management
# 291 = population
# 97 = "priority edit"

# shapeId =  ID for any polygons that have been uploaded to CalFlora via calflora.org
# "rs1515" = the shape ID for the MGP preserve boundary polygon

# projectIds = ID for specific group projects
# as of May 2026 it seems the saved projects with codes are: 
# pr551 = Modini - Weed Treatment - seems like no records
# pr552 = Bouverie - Weed Treatment - seems like no records
# pr553 = Cypress Grove - Weed Treatment - seems like no records
# pr1313 = Fire Forward Learning ISED - seems like no records
# pr1314 = Fire Forward Learning Restoration - seems like no records
# pr1316 = Fire Forward Learning Seed Collection - seems like no records
# pr940 = MGP - 2025 Invasive Plants - 837 records May 2026 but API call here only returns 728
# pr1237 = MGP - 2025 Invasive Plants - no records


# plant lists crnx=px3453



params <- list( #bounds = mgp_bbox,
                shapeId = "rs1515", # this is the shape ID for the MGP polygon, which was uploaded to CalFlora via calflora.org
                dateAfter = "1960-01-01",
                dateBefore = as.character(Sys.Date()),
                csetId = "316", # column set ID
                projectIds = "pr940"
)

response <- GET(
  "https://api.calflora.org/observations",
  query = params,
  add_headers(`X-Api-Key` = calflora_api)
)

dat <- content(response, "text", encoding = "UTF-8") %>% 
  fromJSON(flatten = TRUE)

dat %>% 
  ggplot() +
  geom_point(aes(x = Longitude, y = Latitude))





