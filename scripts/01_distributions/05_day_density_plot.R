# Density plot of day-of-month observation counts faceted by airport origin.

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("origin", "day"))

p <- ggplot(weather_data, aes(x = day, fill = factor(origin))) +
  geom_density(alpha = 0.6, color = "cyan") +
  scale_fill_brewer(palette = "Dark2", name = "Origin") +
  labs(
    title = "Day-of-Month Density Plot by Origin",
    x = "Day of Month",
    y = "Density"
  ) +
  facet_wrap(~origin, scales = "free") +
  theme_bw()

render_and_save_plot(p, "05_day_density_plot.png")
