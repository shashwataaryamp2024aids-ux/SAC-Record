
library(class)
library(caret)
library(GGally)

data(iris)
str(iris)

normalise <- function(x){
  return((x - min(x))/(max(x) - min(x)))
}

set.seed(123)
num_col <- as.data.frame(lapply(iris[, 1:4], normalise))
num_col$Species <- iris$Species   

index <- createDataPartition(num_col$Species, p = 0.8, list = FALSE)

train_data <- num_col[index, ]
test_data  <- num_col[-index, ]

train_labels <- train_data$Species
test_labels  <- test_data$Species

train_data <- train_data[, 1:4]
test_data  <- test_data[, 1:4]

k <- 5
k_near <- knn(train = train_data,
              test = test_data,
              cl = train_labels,
              k = k)

conf_mat <- confusionMatrix(k_near, test_labels)
conf_mat

acc <- conf_mat$overall['Accuracy']
paste("Accuracy:", acc)

plot(test_data$Sepal.Length, test_data$Sepal.Width,
     col = as.numeric(test_labels),
     pch = 19,
     xlab = "Sepal Length",
     ylab = "Sepal Width",
     main = "Actual Species")

legend("topright",
       legend = levels(test_labels),
       col = 1:3,
       pch = 19)

ggpairs(iris, columns = 1:4, aes(color = Species))
