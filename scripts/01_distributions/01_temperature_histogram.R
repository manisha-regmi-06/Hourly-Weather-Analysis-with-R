# Histogram of hourly temperature readings (in degrees Fahrenheit).

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("temp"))

p <- ggplot(weather_data, aes(x = temp)) +
  geom_histogram(
    binwidth = 6,
    color = "red",
    aes(fill = after_stat(count)),
    alpha = 0.6
  ) +
  scale_fill_gradient("Count", low = "green", high = "red") +
  labs(
    title = "Temperature Distribution",
    x = "Temperature (°F)",
    y = "Frequency"
  ) +
  theme_bw()

render_and_save_plot(p, "01_temperature_histogram.png")
