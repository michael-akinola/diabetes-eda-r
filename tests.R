source("analysis.R")
d <- read_diabetes()
p <- split_profiles(d)
key <- do.call(paste, d[-17])
stopifnot(nrow(unique(d)) == 251, sum(d$class == "Positive") == 320,
          identical(p, split_profiles(d)), length(p) == 520,
          !any(key[p == "Train"] %in% key[p == "Test"]),
          all(abs(prop.table(table(p, d$class), 2)["Train", ] - .67) < .04))
x <- symptom_rates(d)
stopifnot(nrow(x) == 14, x$symptom[1] == "Polyuria", x$gap_pp[1] == 68.4)
bad <- d
bad$Polyuria[1] <- "Unknown"
stopifnot(inherits(try(validate_data(bad), silent = TRUE), "try-error"))
