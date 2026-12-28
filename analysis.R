read_diabetes <- function(path = "diabetes_data_upload.csv") {
  if (!file.exists(path)) {
    archive <- tempfile(fileext = ".zip")
    on.exit(unlink(archive))
    download.file("https://archive.ics.uci.edu/static/public/529/early+stage+diabetes+risk+prediction+dataset.zip",
                  archive, mode = "wb")
    d <- read.csv(unz(archive, "diabetes_data_upload.csv"), stringsAsFactors = FALSE)
  } else {
    d <- read.csv(path, stringsAsFactors = FALSE)
  }
  validate_data(d)
  d
}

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
}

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

symptom_rates <- function(d) {
  rates <- function(label) {
    colMeans(d[d$class == label, 3:16] == "Yes") * 100
  }
  pos <- rates("Positive")
  neg <- rates("Negative")
  result <- data.frame(symptom = gsub(".", " ", names(pos), fixed = TRUE),
                       positive_pct = round(pos, 1), negative_pct = round(neg, 1),
                       gap_pp = round(pos - neg, 1), row.names = NULL)
  result[order(-abs(result$gap_pp)), ]
}

plot_rates <- function(x) {
  old <- par(mar = c(4, 10, 3, 1))
  on.exit(par(old))
  colors <- c("#00796B", "#A64414")
  y <- rev(seq_len(nrow(x)))
  plot(NA, xlim = c(0, 100), ylim = c(0.5, max(y) + 1.5), yaxt = "n",
       xlab = "Records reporting Yes (%)", ylab = "", bty = "n",
       main = "Reported symptoms by recorded class")
  axis(2, at = y, labels = x$symptom, las = 1, tick = FALSE, cex.axis = .8)
  abline(v = seq(0, 100, 20), col = "grey92")
  segments(x$positive_pct, y, x$negative_pct, y, col = "grey70", lwd = 2)
  points(x$positive_pct, y, col = colors[1], pch = 16)
  points(x$negative_pct, y, col = colors[2], pch = 17)
  legend("top", c("Positive", "Negative"), col = colors, pch = c(16, 17),
         horiz = TRUE, bty = "n")
}
