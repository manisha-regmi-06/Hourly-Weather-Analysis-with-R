# Scatter plot with linear regression lines for Humidity vs. Wind Gust by month.

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("month", "humid", "wind_gust"))

p <- ggplot(weather_data, aes(x = humid, y = wind_gust, color = factor(month))) +
  geom_point(alpha = 0.4, size = 1.5) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 0.9) +
  scale_color_viridis_d(name = "Month") +
  labs(
    title = "Humidity vs. Wind Gust by Month",
    x = "Relative Humidity (%)",
    y = "Wind Gust (mph)"
  ) +
  theme_bw()

render_and_save_plot(p, "10_wind_gust_vs_humidity.png")
