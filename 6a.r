# Install required packages
install.packages("e1071")   # for Naive Bayes
install.packages("ggplot2") # for visualization

# Load libraries
library(e1071)
library(ggplot2)

# Create dataset
customer_data <- data.frame(
  Age = c(22, 35, 40, 28, 50, 45, 30, 55, 27, 38),
  Visits = c(2, 5, 6, 3, 8, 7, 4, 9, 3, 6),
  Gender = c("Male", "Female", "Female", "Male", "Female", "Male",
             "Female", "Male", "Male", "Female"),
  Membership = c("Regular", "Gold", "Gold", "Regular", "Gold",
                 "Silver", "Silver", "Gold", "Regular", "Silver"),
  Purchase = c("Low", "High", "High", "Low", "High",
               "High", "Medium", "High", "Low", "Medium")
)

# Convert to factors
customer_data$Gender <- as.factor(customer_data$Gender)
customer_data$Membership <- as.factor(customer_data$Membership)
customer_data$Purchase <- as.factor(customer_data$Purchase)

# Split data into training and testing
set.seed(123)
index <- sample(1:nrow(customer_data), 0.7 * nrow(customer_data))

train_data <- customer_data[index, ]
test_data <- customer_data[-index, ]

# Train Naive Bayes model
model <- naiveBayes(Purchase ~ ., data = train_data)

# Make predictions
predictions <- predict(model, test_data)
predictions
# Confusion matrix
conf_matrix <- table(Predicted = predictions, Actual = test_data$Purchase)
print(conf_matrix)

# Accuracy
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
print(accuracy)

# ------------------- Visualizations -------------------

# Bar plot for Purchase distribution
ggplot(customer_data, aes(x = Purchase, fill = Purchase)) +
  geom_bar() +
  labs(title = "Purchase Category Distribution",
       x = "Purchase Category",
       y = "Count") +
  theme_minimal()

# Scatter plot: Age vs Visits
ggplot(customer_data, aes(x = Age, y = Visits, color = Purchase)) +
  geom_point(size = 3) +
  labs(title = "Age vs Visits",
       x = "Age",
       y = "Visits") +
  theme_minimal()

# Box plot: Age vs Purchase
ggplot(customer_data, aes(x = Purchase, y = Age, fill = Purchase)) +
  geom_boxplot() +
  labs(title = "Age vs Purchase Category",
       x = "Purchase Category",
       y = "Age") +
  theme_minimal()

# Add predictions to test data
test_data$Predicted <- predictions

# Scatter plot for prediction results
ggplot(test_data, aes(x = Age, y = Visits, color = Predicted)) +
  geom_point(size = 3) +
  labs(title = "Prediction Results Scatter Plot",
       x = "Age",
       y = "Visits") +
  theme_minimal()


