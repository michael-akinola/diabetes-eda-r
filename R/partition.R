# Allocate whole profiles within each class, targeting 67% of rows.
split_profiles <- function(d, seed = 123) {
  key <- do.call(paste, d[-17])
  profiles <- unique(key)
  id <- match(key, profiles)
  labels <- d$class[!duplicated(key)]
  stopifnot(all(labels[id] == d$class))
  weights <- tabulate(id)
  set.seed(seed)
  train <- unlist(lapply(split(seq_along(profiles), labels), function(ids) {
    ids <- sample(ids)
    cumulative <- cumsum(weights[ids])
    ids[seq_len(which.min(abs(cumulative - 0.67 * sum(weights[ids]))))]
  }))
  ifelse(id %in% train, "Train", "Test")
}
