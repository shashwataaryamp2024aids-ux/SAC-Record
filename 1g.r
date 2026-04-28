students <- as.numeric(readline("Enter number of students: "))
days <- as.numeric(readline("Enter number of days per assessment: "))
assessments <- as.numeric(readline("Enter number of assessments: "))
months <- as.numeric(readline("Enter number of months: "))
threshold <- as.numeric(readline("Enter minimum marks threshold: "))

marks <- c()

for (m in 1:months) {
  for (a in 1:assessments) {
    for (s in 1:students) {
      for (d in 1:days) {
        val <- as.numeric(readline(paste("Month", m, "Assessment", a, "Student", s, "Day", d, ": ")))
        marks <- c(marks, val)
      }
    }
  }
}

arr <- array(marks, dim = c(students, days, assessments, months))

print(arr)

cat("Marks below threshold:\n")

for (m in 1:months) {
  for (a in 1:assessments) {
    for (s in 1:students) {
      for (d in 1:days) {
        if (arr[s, d, a, m] < threshold) {
          cat("Student", s,
              "| Day", d,
              "| Assessment", a,
              "| Month", m,
              "| Marks:", arr[s, d, a, m], "\n")
        }
      }
    }
  }
}