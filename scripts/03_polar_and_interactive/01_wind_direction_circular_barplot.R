# Circular bar plot of average wind direction across days of the month.

library(ggplot2)
library(dplyr)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("day", "wind_dir"))

daily_wind <- weather_data %>%
  group_by(day) %>%
  summarise(avg_wind_dir = mean(wind_dir), .groups = "drop")

p <- ggplot(
  daily_wind,
  aes(x = reorder(factor(day), avg_wind_dir), y = avg_wind_dir, fill = avg_wind_dir)
) +
  geom_bar(stat = "identity", alpha = 0.9) +
  ylim(-25, 400) +
  coord_polar(start = 0) +
  scale_fill_viridis_c(name = "Avg Wind\nDir (°)") +
  labs(
    title = "Circular Bar Plot of Average Wind Direction by Day",
    x = "Day of Month",
    y = "Average Wind Direction (degrees)"
  ) +
  theme_minimal()

render_and_save_plot(p, "15_wind_direction_circular_barplot.png", width = 8, height = 8)
