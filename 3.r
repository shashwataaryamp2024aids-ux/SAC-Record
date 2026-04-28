install.packages("summarytools")

library(summarytools)
library(modeest)

sales_data <- data.frame(
  ProductID = 1:8,
  ProductName = c("Laptop","Mobile","Tablet","Camera","Headphone","Mouse","Keyboard","Charger"),
  Category = c("Electronics","Electronics","Electronics","Electronics","Accessories","Accessories","Accessories","Accessories"),
  Region = c("North","South","East","West","North","South","East","West"),
  MonthlySales = c(50,120,80,30,150,70,60,55),
  Price = c(700,300,250,400,50,20,30,25)
)

str(sales_data)

summary(sales_data)


table(sales_data$Category)
table(sales_data$Region)

mean(sales_data$MonthlySales)
median(sales_data$MonthlySales)
mfv(sales_data$MonthlySales)

var(sales_data$MonthlySales)
sd(sales_data$MonthlySales)
range(sales_data$MonthlySales)

numeric_data <- sales_data[,c("MonthlySales","Price")]
cor_val <- cor(sales_data$MonthlySales,sales_data$Price)
cor_val

cor_mat <- cor(numeric_data)
cor_mat

install.packages("corrplot")
library(corrplot)
corrplot(cor_mat,method = "ellipse")

hist(
  sales_data$MonthlySales,
  main = "Analysis of Monthlysales",
  xlab = "Monthly Sales"
)

boxplot(MonthlySales ~ Category,
  data = sales_data,
  main = "Monthly Sales by Category"
  
)

plot(Price ~ MonthlySales,
     data = sales_data,
     main = "Price vs Monthly Sales",
     xlab = "Price",
     ylab = "Monthlysales",
     pch = 19
)

electronics_sales <- sales_data$MonthlySales[sales_data$Category == "Electronics"]
accessories_sales <- sales_data$MonthlySales[sales_data$Category == "Accessories"]
t.test(electronics_sales, accessories_sales)

aov(MonthlySales ~ Region,data = sales_data)

var.test(accessories_sales,electronics_sales)

wilcox.test(accessories_sales,electronics_sales)

fisher.test(table(sales_data$Category,sales_data$Region))

kruskal.test(MonthlySales ~ Region,data = sales_data)

bartlett.test(MonthlySales ~ Region,data = sales_data)

high_sales <- sales_data$MonthlySales > 100
p <- mean(high_sales)
binomial_prob <- dbinom(0:5, size = 5, prob = p)
binomial_prob

lambda <- mean(sales_data$MonthlySales) / 10
poisson_prob <- dpois(0:10, lambda)
poisson_prob

mean_sales <- mean(sales_data$MonthlySales)
sd_sales <- sd(sales_data$MonthlySales)

normal_density <- dnorm(sales_data$MonthlySales,
                        mean = mean_sales,
                        sd = sd_sales)
normal_density