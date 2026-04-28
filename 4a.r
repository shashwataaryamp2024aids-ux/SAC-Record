
temperature <- c(25,30,28,35,22,27,33,29,31,24,34,26)
humidity <- c(80,60,75,55,85,78,50,70,65,88,52,82)
rainfall <- c(120,40,90,30,150,100,20,85,60,140,25,110)
soilMoisture <- c("High","Medium","High","Low","High","High","Low","Medium","Medium","High","Low","High")
diseaseRisk <- c("High","low","High","low","High","High","Low","High","low","High","low","High")

crop_data <- data.frame(temperature,humidity,rainfall,soilMoisture,diseaseRisk)

crop_data

crop_data$soilMoisture <- as.factor(crop_data$soilMoisture)
crop_data$diseaseRisk <- as.factor(crop_data$diseaseRisk)

str(crop_data)

index <- sample(1:nrow(crop_data),0.7 * nrow(crop_data))
train_data <- crop_data[index, ]
test_data <- crop_data[-index, ]

paste("Training rows:",nrow(train_data))
paste("Testing rows:",nrow(test_data))

  
library(rpart)
disease_tree <- rpart(diseaseRisk ~ ., data = train_data, method = "class",control = rpart.control(minsplit = 2))
print(disease_tree)

install.packages("rpart.plot")
library(rpart.plot)
rpart.plot(disease_tree, main = "Crop Disease Risk Decision Tree",type = 2,box.palette = "-auto")

predict(disease_tree,test_data,type = "class")
                    