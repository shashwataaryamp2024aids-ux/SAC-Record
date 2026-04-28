n <- as.numeric(readline("Enter number of months: "))

sales <- c()

for (i in 1:n) {
  value <- as.numeric(readline(paste("Enter sales for month", i, ": ")))
  sales <- c(sales, value)
}

cat("Sales Vector:", sales, "\n")

total_sales <- sum(sales)
avg_sales <- mean(sales)
highest_sales <- max(sales)
lowest_sales <- min(sales)

cat("Total Sales:", total_sales, "\n")
cat("Average Sales:", avg_sales, "\n")
cat("Highest Sales:", highest_sales, "\n")
cat("Lowest Sales:", lowest_sales, "\n")

above_avg <- sales[sales > avg_sales]

cat("Above Average Sales:", above_avg, "\n")

