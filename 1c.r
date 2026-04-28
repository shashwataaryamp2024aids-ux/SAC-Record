fib <- function(n) {
  if (n == 1) return(0)
  if (n == 2) return(1)
  a <- 0
  b <- 1
  for (i in 3:n) {
    c <- a + b
    a <- b
    b <- c
  }
  return(b)
}

n <- as.numeric(readline("Enter the number of rows: "))

cat("Fibonacci Staircase using for loop:\n")
for (i in 1:n) {
  for (j in 1:i) {
    cat(fib(j), " ")
  }
  cat("\n")
}

cat("Fibonacci Staircase using while loop:\n")
i <- 1
while (i <= n) {
  j <- 1
  while (j <= i) {
    cat(fib(j), " ")
    j <- j + 1
  }
  cat("\n")
  i <- i + 1
}
