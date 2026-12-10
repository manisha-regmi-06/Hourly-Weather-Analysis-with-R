# Bar plot of average visibility by day of month, shaded by average wind speed.

library(ggplot2)
library(dplyr)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("day", "visib", "wind_speed"))

daily_visib <- weather_data %>%
  group_by(day) %>%
  summarise(
    avg_visib = mean(visib),
    avg_wind_speed = mean(wind_speed),
    .groups = "drop"
  )

p <- ggplot(daily_visib, aes(x = factor(day), y = avg_visib, fill = avg_wind_speed)) +
  geom_bar(stat = "identity", alpha = 0.9) +
  scale_fill_viridis_c(name = "Avg Wind Speed\n(mph)") +
  labs(
    title = "Average Visibility by Day of Month",
    x = "Day of Month",
    y = "Average Visibility (miles)"
  ) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

render_and_save_plot(p, "07_visibility_bar_plot.png", width = 10, height = 6)
