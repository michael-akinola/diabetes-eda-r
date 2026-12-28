read_diabetes <- function(path = "diabetes_data_upload.csv") {
  if (!file.exists(path)) {
    archive <- tempfile(fileext = ".zip")
    on.exit(unlink(archive))
    base <- "https://archive.ics.uci.edu/static/public/529/"
    download.file(paste0(base, "early+stage+diabetes+risk+prediction+dataset.zip"),
                  archive, mode = "wb")
    folder <- tempfile()
    dir.create(folder)
    on.exit(unlink(folder, recursive = TRUE), add = TRUE)
    unzip(archive, files = "diabetes_data_upload.csv", exdir = folder)
    d <- read.csv(file.path(folder, "diabetes_data_upload.csv"), stringsAsFactors = FALSE)
  } else {
    d <- read.csv(path, stringsAsFactors = FALSE)
  }
  validate_data(d)
  d
}
