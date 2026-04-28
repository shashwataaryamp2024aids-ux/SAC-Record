price <- as.numeric(readline("Enter price of item: "))
quantity <- as.numeric(readline("Enter quantity purchased: "))

total_cost <- price * quantity

if (total_cost > 500) {
  discount <- total_cost * 0.10
} else {
  discount <- 0
}

final_bill <- total_cost - discount

cat("Total cost:", total_cost, "\n")
cat("Discount:", discount, "\n")
cat("Final bill amount:", final_bill, "\n")
