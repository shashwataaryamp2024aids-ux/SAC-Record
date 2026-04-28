# Install required packages (run once)
#install.packages("factoextra")
install.packages("cluster")

# Load libraries
library(factoextra)
library(cluster)

# Load dataset
data(iris)

# Remove Species column
iris_data <- iris[, -5]

# View data
head(iris_data)

# ---------------- Elbow Method ----------------
fviz_nbclust(iris_data, kmeans, method = "wss") +
  ggtitle("Elbow Method for Optimal k")

# ---------------- K-Means Clustering ----------------
set.seed(123)
kmeans_model <- kmeans(iris_data, centers = 3, nstart = 25)

# Cluster centers
print(kmeans_model$centers)

# Cluster assignments
print(kmeans_model$cluster)

# ---------------- Cluster Visualization ----------------
fviz_cluster(kmeans_model,7
             
             data = iris_data,
             geom = "point",
             ellipse.type = "convex",
             main = "K-Means Clustering on Iris Dataset")

# ---------------- Silhouette Analysis ----------------
sil <- silhouette(kmeans_model$cluster, dist(iris_data))

# Plot silhouette
fviz_silhouette(sil)
