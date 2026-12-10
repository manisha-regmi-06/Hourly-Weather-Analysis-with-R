# Box plot of sea-level pressure across 10 °F temperature bins.

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("temp", "pressure"))

p <- ggplot(
  weather_data,
  aes(
    x = cut_width(temp, width = 10, boundary = 10),
    y = pressure,
    fill = cut_width(temp, width = 10, boundary = 10)
  )
) +
  geom_boxplot(alpha = 0.85, show.legend = FALSE) +
  scale_fill_viridis_d() +
  labs(
    title = "Atmospheric Pressure Across Temperature Ranges",
    x = "Temperature Range (°F)",
    y = "Pressure (mbar)"
  ) +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 30, hjust = 1))

render_and_save_plot(p, "11_pressure_vs_temperature_boxplot.png")
