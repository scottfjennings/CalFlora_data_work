



library(httr2)
library(jsonlite)
library(dplyr)
library(readr)

source("C:/Users/ScottJennings/OneDrive - Audubon Canyon Ranch/Projects/general_data_sources/calflora_api_key.R")
shape_id <- "rx268821"                           # replace with your real shapeId

resp <- request("https://api.calflora.org/observations") |>
  req_headers(
    Accept = "application/json",
    `X-Api-Key` = calflora_api
  ) |>
  req_url_query(
    shapeId = shape_id,
    csetId = 291,
    plantlistId = "px7"
  ) |>
  req_perform()

library(httr2)

resp <- request("https://api.calflora.org/observations") |>
  req_headers(
    Accept = "application/json",
    `X-Api-Key` = calflora_api
  ) |>
  req_url_query(
    shapeId = shape_id
  ) |>
  req_perform()

library(jsonlite)

obs <- fromJSON(rawToChar(resp$body))
obs
length(obs)


resp <- request("https://api.calflora.org/observations") |>
  req_headers(
    Accept = "application/json",
    `X-Api-Key` = calflora_api
  ) |>
  req_url_query(
    shapeId = shape_id
  ) |>
  req_perform()

resp_body_string(resp)

resp <- request("https://api.calflora.org/observations") |>
  req_headers(
    Accept = "application/json",
    `X-Api-Key` = calflora_api
  ) |>
  req_url_query(
    shapeId = shape_id,
    csetId = 291
  ) |>
  req_perform()

resp <- request("https://api.calflora.org/observations") |>
  req_headers(
    Accept = "application/json",
    `X-Api-Key` = calflora_api
  ) |>
  req_url_query(
    shapeId = shape_id,
    plantlistId = "px7"
  ) |>
  req_perform()



obs_txt <- resp_body_string(resp)
obs_dat <- fromJSON(obs_txt, flatten = TRUE)

obs_df <- tibble::as_tibble(obs_dat)

print(obs_df)
write_csv(obs_df, "calflora_observations.csv")