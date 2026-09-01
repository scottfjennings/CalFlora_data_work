



library(tidyverse)
library(here)
library(httr2)
library(httr)
library(jsonlite)
library(sf)

# you need a CalFlora API key to use the download functions in this package. Contact CalFlora admin at spprt@calflora.org 
# since your API key should be treated like a password, it is easiest to store it in a separate script or text file and read it in with:
source("C:/Users/ScottJennings/OneDrive - Audubon Canyon Ranch/Projects/general_data_sources/calflora_api_key.R")

# mgp_bbox = "-122.69,37.94,-122.67,37.92"  # xmin,ymax,xmax,ymin; upper left, lower right


#-----------------------------
# pretty sure this chunk is deprecated
#data_dir <- here("data")
#dir.create(data_dir, recursive = TRUE, showWarnings = FALSE)

#calflora_zip <- file.path(data_dir, "calflora_observations.zip")

#download.file(
#  url = "https://www.calflora.org/downloads/observations_dwca.zip",
#  destfile = calflora_zip,
#  mode = "wb"
#)
#-----------------------------



# the first thing you might want to do is download metadata
source(here("code/cf_metadata_df.R"))

# columnsets are predefined sets of column names. each column set has an id that can be used as a parameter in the cf_observations_df() and other queries. Reference this metadata data frame to figure out which columnset id you want to use.
calflora_columnsets <- cf_metadata_download("columnsets")

# searchPolygons are predefined spatial polygons that have been uploaded to CalFlora. each searchPolgon has an id that can be used as a parameter in the cf_observations_df() and other queries. Reference this metadata data frame to figure out which searchPolygon id you want to use.
calflora_searchPolygons <- cf_metadata_download("searchPolygons")

# plantlists are predefined lists of plant species that have been created in CalFlora. each plantlist has an id that can be used as a parameter in the cf_observations_df() and other queries.  Reference this metadata data frame to figure out which plantlist id you want to use.
calflora_plantlists <- cf_metadata_download("plantlists")

# projects are used to group sets of CalFlora observations together. each project has an id that can be used as a parameter in the cf_observations_df() and other queries. Reference this metadata data frame to figure out which project id you want to use.
calflora_projects <- cf_metadata_download("projects")


#### defining query parameters
# 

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
  csetId = "ACR-WT", # column set ID
  projectIds = "pr940"
)




obs_acr_wt <- cf_observations_df(params <- list(
  shapeId = "rs1515", # this is the shape ID for the MGP polygon, which was uploaded to CalFlora via calflora.org
  dateAfter = "1960-01-01",
  dateBefore = as.character(Sys.Date()),
  csetId = "ACR-WT", # column set ID
  projectIds = "pr940"
)) 


mgp_observations2 <- cf_observations_df(params <- list(
  shapeId = "rs1515", # this is the shape ID for the MGP polygon, which was uploaded to CalFlora via calflora.org
  csetId = "316" # column set ID
)) 


dat %>% 
  ggplot() +
  geom_point(aes(x = Longitude, y = Latitude))




zz <- request("https://api.calflora.org/workSessions") |>
  req_headers(`X-Api-Key` = calflora_api) |>
  req_url_query(
    projectId = "pr940"
  ) |>
  req_perform() |>
  resp_body_json(simplifyVector = TRUE)




