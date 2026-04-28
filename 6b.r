# Install required packages
install.packages("e1071")
install.packages("ggplot2")
install.packages("caret")

# Load libraries
library(e1071)
library(ggplot2)
library(caret)

# Load dataset
data(iris)
head(iris)

# Split dataset
set.seed(123)
index <- createDataPartition(iris$Species, p = 0.7, list = FALSE)

train_data <- iris[index, ]
test_data  <- iris[-index, ]

# Train Naive Bayes model
model <- naiveBayes(Species ~ ., data = train_data)
print(model)

# Predictions
predictions <- predict(model, test_data)
print(predictions)

# Confusion matrix
conf_mat <- confusionMatrix(predictions, test_data$Species)
print(conf_mat)

# Accuracy
accuracy <- conf_mat$overall["Accuracy"]
print(accuracy)

# Add predictions to test data
test_data$Predicted <- predictions

# Visualization
ggplot(test_data, aes(x = Sepal.Length, y = Sepal.Width, color = Predicted)) +
  geom_point(size = 3) +
  labs(title = "Iris Classification using Naive Bayes",
       x = "Sepal Length",
       y = "Sepal Width") +
  theme_minimal()

