# One row per distinct profile. The binary response is symptom reporting.
associations <- function(d) {
  u <- unique(d)
  estimates <- lapply(names(u)[3:16], function(field) {
    yes <- u[[field]] == "Yes"
    positive <- u$class == "Positive"
    tab <- table(positive, yes)
    fit <- glm(yes ~ positive + Age + Gender, data = u, family = binomial())
    stopifnot(fit$converged, fit$rank == 4L)
    beta <- coef(fit)[[2]]
    se <- sqrt(vcov(fit)[2, 2])
    ci <- exp(beta + c(-1, 1) * qnorm(.975) * se)
    data.frame(symptom = gsub(".", " ", field, fixed = TRUE),
               crude_or = tab[2, 2] * tab[1, 1] / (tab[1, 2] * tab[2, 1]),
               adjusted_or = exp(beta), lower = ci[1], upper = ci[2],
               p = fisher.test(tab)$p.value)
  })
  out <- do.call(rbind, estimates)
  out$q <- p.adjust(out$p, method = "BH")
  out[order(out$adjusted_or, decreasing = TRUE), ]
}

subgroups <- function(d) {
  u <- unique(d)
  bands <- ifelse(u$Age < 50, "Under 50", "50 and over")
  groups <- c(split(u, u$Gender), split(u, bands))
  do.call(rbind, lapply(names(groups), function(label) {
    x <- groups[[label]]
    data.frame(group = label, positive = sum(x$class == "Positive"),
               negative = sum(x$class == "Negative"), symptom_rates(x),
               row.names = NULL)
  }))
}

sensitivity <- function(d) {
  x <- merge(symptom_rates(d), symptom_rates(unique(d)), by = "symptom",
             suffixes = c("_rows", "_profiles"))
  x$change <- round(x$gap_pp_profiles - x$gap_pp_rows, 1)
  x[order(-abs(x$change)), ]
}
