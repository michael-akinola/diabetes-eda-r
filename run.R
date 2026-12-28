source("analysis.R")
d <- read_diabetes()
dir.create("results", showWarnings = FALSE)
outputs <- list(symptoms = symptom_rates(d), distinct = symptom_rates(unique(d)),
                sensitivity = sensitivity(d), associations = associations(d),
                groups = subgroups(d),
                split = data.frame(row = seq_len(nrow(d)), partition = split_profiles(d)))
for (name in names(outputs)) {
  write.csv(outputs[[name]], file.path("results", paste0(name, ".csv")), row.names = FALSE)
}
draw_figures(d)
file.copy("results/prevalence.pdf", "results/symptoms.pdf", overwrite = TRUE)
capture.output(sessionInfo(), file = "results/session.txt")
