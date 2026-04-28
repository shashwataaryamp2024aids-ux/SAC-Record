h <- as.numeric(readline("Enter number of households: "))
m <- as.numeric(readline("Enter number of months: "))

data <- c()

for (i in 1:h) {
  for (j in 1:m) {
    val <- as.numeric(readline(paste("Household", i, "Month", j, ": ")))
    data <- c(data, val)
  }
}

mat <- matrix(data, nrow = h, ncol = m, byrow = TRUE)

rownames(mat) <- paste("Household", 1:h)
colnames(mat) <- paste("Month", 1:m)

print(mat)

row_total <- rowSums(mat)
col_avg <- colMeans(mat)

cat("Row-wise Total Consumption:\n")
print(row_total)

cat("Column-wise Average Consumption:\n")
print(col_avg)

cat("Highest Usage:", max(mat), "\n")
cat("Lowest Usage:", min(mat), "\n")
