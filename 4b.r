install.packages("rpart")        
install.packages("rpart.plot")   
install.packages("caret")        

library(rpart)
library(rpart.plot)
library(caret)

data(iris)
head(iris)

train_index <- createDataPartition(iris$Species, p = 0.8, list = FALSE)
train_data <- iris[train_index, ]
test_data <- iris[-train_index, ]


nrow(train_data)
nrow(test_data)

iris_tree <- rpart(Species ~ ., data = train_data, method = "class")
print(iris_tree)

rpart.plot(iris_tree)

predictions <- predict(iris_tree, test_data, type = "class")
predictions
confusionMatrix(predictions, test_data$Species)
