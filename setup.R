# Use a project-local library, including for the renv bootstrap.
dir.create(".library", showWarnings = FALSE)
.libPaths(c(normalizePath(".library"), .libPaths()))
repo <- Sys.getenv("RENV_CONFIG_REPOS_OVERRIDE",
                   "https://packagemanager.posit.co/cran/2025-10-15")
options(repos = c(CRAN = repo))
if (!file.exists(".library/renv/DESCRIPTION")) {
  install.packages("renv", lib = ".library")
}
renv::restore(library = normalizePath(".library"), prompt = FALSE)
