files <- c(list.files("R", full.names = TRUE), list.files(pattern = "[.]R$"),
           list.files("tests", pattern = "[.]R$", full.names = TRUE, recursive = TRUE))
rules <- list(lintr::assignment_linter(), lintr::equals_na_linter(),
              lintr::seq_linter(), lintr::T_and_F_symbol_linter(),
              lintr::trailing_whitespace_linter(), lintr::line_length_linter(110L))
issues <- lapply(files, lintr::lint, linters = rules)
if (any(lengths(issues) > 0)) {
  print(issues[lengths(issues) > 0])
  stop("Resolve the lint findings before publishing")
}
