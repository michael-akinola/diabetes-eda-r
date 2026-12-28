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

plot_forest <- function(a) {
  old <- par(mar = c(4, 10, 3, 1))
  on.exit(par(old))
  y <- rev(seq_len(nrow(a)))
  plot(a$adjusted_or, y, log = "x", type = "n", yaxt = "n", bty = "n",
       xlim = range(a$lower, a$upper), xlab = "Adjusted odds ratio (log scale)",
       ylab = "", main = "Symptom reporting by class | 95% intervals")
  axis(2, y, a$symptom, las = 1, tick = FALSE, cex.axis = .85)
  abline(v = 1, lty = 2, col = "grey45")
  segments(a$lower, y, a$upper, y, col = "#42728C", lwd = 2)
  points(a$adjusted_or, y, pch = 16, col = "#153C56")
}

plot_heatmap <- function(u) {
  phi <- cor(1 * (u[3:16] == "Yes"))
  labels <- gsub(".", " ", colnames(phi), fixed = TRUE)
  old <- par(mar = c(9, 9, 4, 1))
  on.exit(par(old))
  palette <- colorRampPalette(c("#A64414", "white", "#00796B"))(101)
  i <- seq_along(labels)
  image(i, i, phi, zlim = c(-1, 1), col = palette, axes = FALSE,
        xlab = "", ylab = "", main = "Symptom co-occurrence | distinct profiles")
  axis(1, i, labels, las = 2, tick = FALSE, cex.axis = .8)
  axis(2, i, labels, las = 1, tick = FALSE, cex.axis = .8)
  text(row(phi), col(phi), sprintf("%.1f", phi), cex = .66,
       col = ifelse(abs(phi) > .65, "white", "#153C56"))
  mtext("Phi correlation: orange = negative, teal = positive", line = .25, cex = .85)
}

plot_age <- function(u) {
  boxplot(Age ~ class, data = u, horizontal = TRUE, las = 1, bty = "n",
          xlab = "Age in years", col = c("#F2BA96", "#80CEC1"),
          main = "Age by recorded class | distinct profiles")
}

plot_groups <- function(g) {
  labels <- unique(g$group)
  x <- sapply(labels, function(label) {
    rows <- g[g$group == label, ]
    rows$gap_pp[match(c("Polyuria", "Polydipsia"), rows$symptom)]
  })
  colors <- c("#00796B", "#A64414")
  barplot(x, beside = TRUE, col = colors, border = NA, ylim = c(0, 110),
          names.arg = labels, ylab = "Gap in percentage points",
          main = "Positive minus negative | distinct profiles")
  legend("top", c("Polyuria", "Polydipsia"), fill = colors, horiz = TRUE, bty = "n")
}

draw_figures <- function(d) {
  u <- unique(d)
  charts <- list(prevalence = function() plot_rates(symptom_rates(d)),
                 forest = function() plot_forest(associations(d)),
                 age = function() plot_age(u),
                 heatmap = function() plot_heatmap(u),
                 groups = function() plot_groups(subgroups(d)))
  for (name in names(charts)) {
    pdf(file.path("results", paste0(name, ".pdf")), width = 9,
        height = if (name == "heatmap") 9 else 6, useDingbats = FALSE)
    tryCatch(charts[[name]](), finally = dev.off())
  }
}
