num_cars <- as.numeric(readline("Enter number of cars: "))

Models <- c()
RegNos <- c()
Prices <- c()
Available <- c()
CarType <- c()

for (i in 1:num_cars) {
  cat("Enter details for Car", i, ":\n")
  
  model <- readline("Enter car model: ")
  reg <- readline("Enter registration number: ")
  price <- as.numeric(readline("Enter price: "))
  avail <- as.logical(readline("Is the car available? (TRUE/FALSE): "))
  type <- readline("Enter car type (Sedan/SUV/Hatchback): ")
  
  Models <- c(Models, model)
  RegNos <- c(RegNos, reg)
  Prices <- c(Prices, price)
  Available <- c(Available, avail)
  CarType <- c(CarType, type)
}

CarType <- factor(CarType, levels = c("Sedan", "SUV", "Hatchback"))

car_df <- data.frame(
  Model = Models,
  Registration = RegNos,
  Price = Prices,
  Available = Available,
  Type = CarType
)

print(car_df)

cat("Available Cars:\n")
print(car_df[car_df$Available == TRUE, ])

search_type <- readline("Enter car type to search: ")

cat("Cars of type", search_type, ":\n")
print(car_df[car_df$Type == search_type, ])