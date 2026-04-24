# CS 1320 Final Project - Option 2: Coding an Algorithm
# Author: Dennis Wrest
# Description: This algorithm calculates and visualizes the round-trip fuel 
# costs for personal vehicles based on their MPG, trip distance, and current fuel prices.

# Load necessary visualization library
library(ggplot2)

# STEP 1: Load the Data
# (If using the CSV, you would use: truck_data <- read.csv("truck_data.csv"))
# For the sake of the standalone code submission, here is the dataframe built natively:
truck_data <- data.frame(
  Vehicle = c("02 Chevy S-10", "98 Jeep Cherokee"),
  MPG = c(15.0, 13.0),
  Tank_Capacity_Gal = c(18.5, 23.0)
)

# STEP 2: Define the Route Variables (The Inputs)
round_trip_distance <- 28    # Total miles for the planned trip
fuel_price_per_gal <- 3.45   # Average price per gallon of gas in dollars

# STEP 3: The Algorithm - Calculate Fuel Needs and Total Cost
# This mathematically processes each vehicle's specifications against the route variables
truck_data$Gallons_Needed <- round_trip_distance / truck_data$MPG
truck_data$Total_Trip_Cost <- truck_data$Gallons_Needed * fuel_price_per_gal

# STEP 4: Generate the Data Visualization
# Graphing the specific data to easily compare the financial impact of each vehicle
cost_graph <- ggplot(truck_data, aes(x = reorder(Vehicle, Total_Trip_Cost), y = Total_Trip_Cost, fill = Vehicle)) +
  geom_bar(stat = "identity", color = "black", alpha = 0.8, width = 0.5) +
  geom_text(aes(label = paste0("$", round(Total_Trip_Cost, 2))), vjust = -0.5, size = 5, fontface = "bold") +
  labs(
    title = "Round-Trip Fuel Cost Analysis",
    subtitle = paste("Based on a", round_trip_distance, "mile round-trip at $", fuel_price_per_gal, "/gallon"),
    x = "Vehicle Model",
    y = "Total Estimated Fuel Cost ($)"
  ) +
  scale_fill_manual(values = c("02 Chevy S-10" = "#377EB8", "98 Jeep Cherokee" = "#E41A1C")) +
  theme_minimal() +
  theme(
    legend.position = "none", 
    axis.text.x = element_text(size = 12, face = "bold"),
    plot.title = element_text(face = "bold", size = 14)
  )

# Print the graph to the viewer
print(cost_graph)
