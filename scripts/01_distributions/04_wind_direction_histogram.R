# Histogram of wind direction (in degrees, 0-360).

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("wind_dir"))

p <- ggplot(weather_data, aes(x = wind_dir)) +
  geom_histogram(
    binwidth = 10,
    color = "brown",
    aes(fill = after_stat(count)),
    alpha = 0.6
  ) +
  scale_fill_gradient("Count", low = "green", high = "brown") +
  labs(
    title = "Wind Direction Distribution",
    x = "Wind Direction (degrees)",
    y = "Frequency"
  ) +
  theme_bw()

render_and_save_plot(p, "04_wind_direction_histogram.png")
