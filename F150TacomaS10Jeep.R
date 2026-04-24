# Load necessary libraries
library(readxl)
library(ggplot2)

# STEP 1: Load the EIA Gas Price Data
# Pulling from the exact file path and tab on your computer
gas_data <- read_excel("C:/Users/Dennis Wrest/Downloads/pswrgvwall.xlsx", sheet = "Data 1")

# STEP 2: Build the Vehicle Dataframe
truck_data <- data.frame(
  Vehicle = c("02 Chevy S-10", "98 Jeep Cherokee", "24 Ford F-150", "24 Toyota Tacoma"),
  MPG = c(15.0, 13.0, 21.0, 20.0),
  Tank_Capacity_Gal = c(18.5, 23.0, 26.0, 21.1)
)

# STEP 3: Define the Route Variables (The Inputs)
round_trip_distance <- 350

# Extract the most recent gas price from the very bottom row of the EIA data 
fuel_price_per_gal <- as.numeric(gas_data[nrow(gas_data), 2])

# STEP 4: The Algorithm - Calculate Fuel Needs and Total Cost
truck_data$Gallons_Needed <- round_trip_distance / truck_data$MPG
truck_data$Total_Trip_Cost <- truck_data$Gallons_Needed * fuel_price_per_gal

# STEP 5: Generate the Data Visualization
cost_graph <- ggplot(truck_data, aes(x = reorder(Vehicle, Total_Trip_Cost), y = Total_Trip_Cost, fill = Vehicle)) +
  geom_bar(stat = "identity", color = "black", alpha = 0.8) +
  geom_text(aes(label = paste0("$", round(Total_Trip_Cost, 2))), vjust = -0.5, size = 4.5, fontface = "bold") +
  labs(
    title = "Round-Trip Fuel Cost Analysis by Vehicle",
    subtitle = paste("Based on a", round_trip_distance, "mile round-trip at $", round(fuel_price_per_gal, 2), "/gallon"),
    x = "Vehicle Model",
    y = "Total Estimated Fuel Cost ($)"
  ) +
  scale_fill_brewer(palette = "Set1") +
  theme_minimal() +
  theme(
    legend.position = "none"
  )
vehicles <- read.csv("C:/Users/Dennis Wrest/Downloads/vehicles.csv (1)/vehicles.csv")
# Print the graph to the viewer
print(cost_graph)
