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
