# Install required packages (run once)
# install.packages("caret")
# install.packages("ggplot2")
 #install.packages("scatterplot3d")

# Load libraries
library(caret)
library(ggplot2)
library(scatterplot3d)

# Load dataset
data(mtcars)
head(mtcars)

# Split data
set.seed(42)
index <- createDataPartition(mtcars$mpg, p = 0.7, list = FALSE)

train_data <- mtcars[index, ]
test_data  <- mtcars[-index, ]

# ---------------- Simple Linear Regression ----------------
lin_model <- lm(mpg ~ hp, data = train_data)
summary(lin_model)

# Prediction
prediction <- predict(lin_model, test_data)
print(prediction)

# Evaluation
mse <- mean((test_data$mpg - prediction)^2)
print(mse)

r_squared <- cor(test_data$mpg, prediction)^2
print(r_squared)

# Plot: MPG vs Horsepower
ggplot(train_data, aes(x = hp, y = mpg)) +
  geom_point(color = "blue") +
  geom_smooth(method = "lm", color = "black") +
  ggtitle("MPG vs Horsepower") +
  theme_minimal()

# ---------------- Multiple Linear Regression ----------------
mul_model <- lm(mpg ~ wt + hp + disp, data = train_data)
summary(mul_model)

# Prediction
pred_mul <- predict(mul_model, test_data)
print(pred_mul)

# ---------------- 3D Scatter Plot ----------------
scatterplot3d(mtcars$wt, mtcars$hp, mtcars$mpg,
              main = "MPG vs Weight and Horsepower",
              xlab = "Weight",
              ylab = "Horsepower",
              zlab = "Miles Per Gallon",
              pch = 19)

