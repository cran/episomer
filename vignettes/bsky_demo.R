## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----setup--------------------------------------------------------------------
library(episomer)

## ----eval=FALSE---------------------------------------------------------------
# handle <- Sys.getenv("bluesky_id")
# password <- Sys.getenv("bluesky_pwd")
# 
# infos <- bluesky_create_session(handle, password)
# token <- infos$access_jwt

## ----eval=FALSE---------------------------------------------------------------
# posts <- bluesky_search(
#   query = "covid19",
#   token = token,
#   plan = list(
#     since = NULL,
#     until = NULL
#   )
# )

## ----eval=FALSE---------------------------------------------------------------
# posts_content <- posts$results$posts
# elements <- bluesky_extract_many_posts_elements(posts_content)
# elements[[1]]

## ----eval=FALSE---------------------------------------------------------------
# bluesky_extract_post_elements <- function(post) {
#   list(
#     author_infos = bluesky_extract_post_author_infos(post),
#     text = bluesky_extract_post_text(post),
#     created_at = extract_post_created_at(post),
#     langs = bluesky_extract_post_langs(post),
#     hashtags = bluesky_extract_post_hashtags(post),
#     url = bluesky_create_post_url(post),
#     id = bluesky_create_post_id(post)
#   )
# }

## ----eval=FALSE---------------------------------------------------------------
# posts <- bluesky_search_paginated(
#   keyword = "covid19",
#   access_jwt = token,
#   until = "2025-07-10T00:00:00",
#   since = NULL,
#   max_posts = 300
# )

## ----eval=FALSE---------------------------------------------------------------
# posts_content <- posts$posts
# elements <- bluesky_extract_many_posts_elements(posts_content)
# elements[[1]]

## -----------------------------------------------------------------------------
posts <- jsonlite::read_json(system.file(package = "episomer", "bsky_sample", "posts.json"))

