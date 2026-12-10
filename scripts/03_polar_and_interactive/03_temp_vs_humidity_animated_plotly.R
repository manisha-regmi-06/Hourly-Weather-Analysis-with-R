# Interactive animated Plotly scatter plot of Temperature vs. Humidity across hours by month.

library(ggplot2)
library(plotly)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("origin", "month", "hour", "temp", "humid"))

p <- suppressWarnings(
  ggplot(weather_data, aes(x = temp, y = humid, color = origin)) +
    geom_point(aes(frame = hour, ids = origin), alpha = 0.5, size = 1.2) +
    scale_x_log10() +
    facet_wrap(~month) +
    labs(
      title = "Temperature vs. Humidity Animated by Hour",
      x = "Temperature (°F, log10 scale)",
      y = "Relative Humidity (%)",
      color = "Origin"
    ) +
    theme_bw()
)

fig <- ggplotly(p)

render_and_save_widget(fig, "17_temp_vs_humidity_animated.html")
