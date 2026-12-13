test_that("Imported data contain 30 distinct x values", {
  paper <- read.csv(
    system.file("extdata", "ai.csv",
                package = "wendiquad")
  )
  
  expect_equal(nrow(paper), 30L)
  expect_equal(length(unique(paper$x)), 30L)
  expect_false(anyNA(paper))
  expect_equal(sort(paper$x), seq(-7.5, 7, by = 0.5))
})