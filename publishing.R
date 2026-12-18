## Init book
##

# babelquarto::quarto_multilingual_book(
#   parent_dir = ".",
#   project_dir = "book",
#   main_language = "en",
#   further_languages = c("da", "sw"),
#   register_languages = TRUE,
#   site_url = "https://knowledge.freesearchr.org",
#   placement = c("sidebar", "navbar")
# )

# pak::pak("agdamsbo/FreesearchR")

## Rendering the multilanguage book
# pak::pak("ropensci-review-tools/babelquarto")
babelquarto::render_book(
  file.path(".", "book"),
  site_url = "https://knowledge.freesearchr.org/"
)


## Generating NEWS.md file
# pak::pak("autonewsmd")

## STEPS
##
## Update version in DESCRIPTION
## Run script below to update NEWS.md
## Push all commits
## Release latest version

{
library(autonewsmd)
  latest_tag <- paste0(
    "v",
    gsub('Version: ', '', readLines(here::here('DESCRIPTION'))[3])
  )

  ## Will fail if already tagged; only run when new version is ready.
  git2r::tag(name = latest_tag)

  an <- autonewsmd$new(repo_name = "FreesearchR-knowledge")
  an$generate()
  an$write(force = TRUE)
  git2r::add(path = "NEWS.md")
  git2r::commit(message = paste("docs: news for", latest_tag))
}

# pak::pak("usethis")
usethis::use_github_release()
## On custom translations
##
## See: https://quarto.org/docs/authoring/language.html#custom-translations
## And: https://docs.ropensci.org/babelquarto/articles/configuration.html
