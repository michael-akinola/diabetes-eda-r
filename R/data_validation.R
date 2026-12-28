validate_data <- function(d) {
  schema <- c("Age", "Gender", "Polyuria", "Polydipsia", "sudden.weight.loss",
              "weakness", "Polyphagia", "Genital.thrush", "visual.blurring",
              "Itching", "Irritability", "delayed.healing", "partial.paresis",
              "muscle.stiffness", "Alopecia", "Obesity", "class")
  stopifnot(identical(names(d), schema), nrow(d) == 520, !anyNA(d),
            is.numeric(d$Age), all(d$Age > 0 & d$Age <= 120),
            setequal(d$Gender, c("Male", "Female")),
            setequal(d$class, c("Positive", "Negative")),
            all(vapply(d[3:16], setequal, logical(1), c("Yes", "No"))))
  key <- do.call(paste, d[-17])
  stopifnot(!any(duplicated(key) & d$class != d$class[match(key, key)]))
}
