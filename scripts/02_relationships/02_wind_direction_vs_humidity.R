# Scatter plot with linear regression lines for Wind Direction vs. Humidity by origin.

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("origin", "wind_dir", "humid"))

p <- ggplot(weather_data, aes(x = wind_dir, y = humid, color = factor(origin))) +
  geom_point(alpha = 0.35, size = 1.2) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 1) +
  scale_color_viridis_d(name = "Origin") +
  labs(
    title = "Wind Direction vs. Humidity",
    x = "Wind Direction (degrees)",
    y = "Relative Humidity (%)"
  ) +
  theme_bw()

render_and_save_plot(p, "09_wind_direction_vs_humidity.png")
