# Density plot of relative humidity faceted by month.

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("month", "humid"))

p <- ggplot(weather_data, aes(x = humid, fill = factor(month))) +
  geom_density(alpha = 0.6, color = "cyan") +
  scale_fill_viridis_d(name = "Month") +
  labs(
    title = "Humidity Density Plot by Month",
    x = "Relative Humidity (%)",
    y = "Density"
  ) +
  facet_wrap(~month, scales = "free") +
  theme_bw()

render_and_save_plot(p, "06_humidity_density_plot.png", width = 11, height = 7)
