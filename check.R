library(testthat)
source("tests.R")
testthat::test_dir("tests/testthat", env = environment(), reporter = "summary",
                   stop_on_failure = TRUE)
