# Jittered box plot of atmospheric pressure across 45-degree wind direction sectors.

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("wind_dir", "pressure"))

p <- ggplot(
  weather_data,
  aes(
    x = cut_width(wind_dir, width = 45, boundary = 0),
    y = pressure,
    fill = cut_width(wind_dir, width = 45, boundary = 0)
  )
) +
  geom_boxplot(alpha = 0.8, outlier.shape = NA, show.legend = FALSE) +
  geom_jitter(color = "brown", size = 0.2, alpha = 0.25, width = 0.2) +
  scale_fill_viridis_d() +
  labs(
    title = "Pressure by Wind Direction Sector (Jitter Boxplot)",
    x = "Wind Direction Sector (degrees)",
    y = "Pressure (mbar)"
  ) +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 30, hjust = 1))

render_and_save_plot(p, "13_wind_direction_vs_pressure_jitter_boxplot.png")
