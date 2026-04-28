# Step 1: Create Dataset
parking_data <- data.frame(
  Distance = c(50, 120, 80, 30, 200, 60, 150, 40, 100, 170),
  TimeOfDay = c(9, 14, 11, 8, 18, 10, 16, 7, 13, 19),
  VehicleDensity = c(20, 60, 45, 15, 80, 30, 70, 10, 55, 75),
  ParkingDuration = c(30, 90, 60, 20, 120, 45, 100, 15, 70, 110),
  Status = factor(c("Occupied", "Occupied", "Occupied", "Vacant",
                    "Occupied", "Vacant", "Occupied", "Vacant",
                    "Occupied", "Occupied"))
)

# Step 2: Features and Labels
features <- parking_data[, 1:4]
labels <- parking_data$Status

# Step 3: Scatter Plot (only points)
plot(parking_data$TimeOfDay, parking_data$VehicleDensity,
     pch = 19,
     xlab = "Time Of Day",
     ylab = "Vehicle Density",
     main = "Parking Data")

legend("topleft",
       legend = levels(labels),
       pch = 19)

# Step 4: Normalize
normalize <- function(x) {
  (x - min(x)) / (max(x) - min(x))
}
features_norm <- as.data.frame(lapply(features, normalize))

# Step 5: Train-Test Split
set.seed(123)
n <- nrow(features_norm)

train_index <- sample(1:n, size = 0.7 * n)

train_data <- features_norm[train_index, ]
test_data  <- features_norm[-train_index, ]

train_labels <- labels[train_index]
test_labels  <- labels[-train_index]

# Step 6: KNN
library(class)

predicted <- knn(train = train_data,
                 test = test_data,
                 cl = train_labels,
                 k = 3)

# Step 7: Confusion Matrix & Accuracy
conf_mat <- table(Predicted = predicted, Actual = test_labels)
print(conf_mat)

accuracy <- sum(diag(conf_mat)) / sum(conf_mat)
print(paste("Accuracy:", accuracy))

plot(test_data$TimeOfDay, test_data$VehicleDensity,
     pch = 19,
     xlab = "Time Of Day (Normalized)",
     ylab = "Vehicle Density (Normalized)",
     main = "KNN Classification Output")

legend("topleft",
       legend = c("Occupied", "Vacant"),
       pch = 19)

library(GGally)
ggpairs(parking_data, aes(color = Status))
