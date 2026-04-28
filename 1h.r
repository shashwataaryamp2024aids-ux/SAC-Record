num_clients <- as.numeric(readline("Enter number of clients: "))
max_days <- as.numeric(readline("Enter maximum recommended travel days: "))

itineraries <- list()

for (i in 1:num_clients) {
  cat("Enter details for Client", i, ":\n")
  
  client_name <- readline("Enter client name: ")
  itinerary_id <- readline("Enter itinerary ID: ")
  
  n <- as.numeric(readline("Enter number of destinations: "))
  
  destinations <- c()
  days <- c()
  transport <- c()
  
  for (j in 1:n) {
    dest <- readline(paste("Enter destination", j, "name: "))
    d <- as.numeric(readline(paste("Enter number of days in", dest, ": ")))
    t <- readline(paste("Enter mode of transport to", dest, ": "))
    
    destinations <- c(destinations, dest)
    days <- c(days, d)
    transport <- c(transport, t)
  }
  
  itineraries[[i]] <- list(
    Client = client_name,
    ID = itinerary_id,
    Destinations = destinations,
    Days = days,
    Transport = transport
  )
}

print(itineraries)

cat("Clients with total travel days exceeding", max_days, ":\n")

for (i in 1:num_clients) {
  total_days <- sum(itineraries[[i]]$Days)
  
  if (total_days > max_days) {
    cat("Client:", itineraries[[i]]$Client,
        "| Itinerary ID:", itineraries[[i]]$ID,
        "| Total Days:", total_days, "\n")
  }
}