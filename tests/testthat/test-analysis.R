test_that("invalid inputs stop before analysis", {
  for (field in c("Age", "Gender", "class", "Itching")) {
    broken <- d
    broken[[field]][1] <- NA
    expect_error(validate_data(broken))
  }
  expect_error(validate_data(d[-1, ]))
  expect_error(validate_data(d[-1]))
  conflict <- d
  pair <- which(duplicated(d))[1]
  conflict$class[pair] <- if (d$class[pair] == "Positive") "Negative" else "Positive"
  expect_error(validate_data(conflict))
})

test_that("profile weighting changes the denominator and symptom gaps", {
  u <- unique(d)
  expect_equal(sum(u$class == "Positive"), 173)
  s <- sensitivity(d)
  expect_equal(s$change[s$symptom == "weakness"], -9)
  expect_equal(s$gap_pp_profiles[s$symptom == "Polyuria"], 67)
  expect_equal(symptom_rates(u)$symptom[1:2], c("Polyuria", "Polydipsia"))
  g <- subgroups(d)
  expect_equal(nrow(g), 56)
  expect_equal(unique(g$negative[g$group == "Female"]), 11)
})

test_that("odds and multiplicity calculations match reference counts", {
  a <- associations(d)
  expect_equal(nrow(a), 14)
  expect_equal(a$crude_or[a$symptom == "Polyuria"], 127 * 73 / (46 * 5))
  expect_true(all(a$lower > 0 & a$lower < a$adjusted_or &
                  a$upper > a$adjusted_or & is.finite(a$upper)))
  expect_equal(a$q, p.adjust(a$p, "BH"))
  expect_equal(sum(a$q < .05), 10)
  expect_equal(associations(unique(d)), a)
})
