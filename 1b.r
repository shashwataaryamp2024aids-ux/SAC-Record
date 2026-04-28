marks <- as.numeric(readline("Enter student marks: "))

if (marks >= 90) {
  grade <- "A"
} else if (marks >= 75) {
  grade <- "B"
} else if (marks >= 50) {
  grade <- "C"
} else {
  grade <- "F"
}

cat("Grade assigned:", grade, "\n")

feedback <- switch(grade,
                   "A" = "Excellent performance",
                   "B" = "Good performance",
                   "C" = "Average performance",
                   "F" = "Needs improvement")

cat("Feedback:", feedback, "\n")
