# Box plot of wind gust speeds across visibility levels, grouped by airport origin.

library(ggplot2)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("origin", "visib", "wind_gust"))

p <- ggplot(weather_data, aes(x = factor(visib), y = wind_gust, fill = origin)) +
  geom_boxplot(alpha = 0.85) +
  facet_wrap(~visib, scales = "free") +
  scale_fill_brewer(palette = "Set2", name = "Origin") +
  labs(
    title = "Wind Gust vs. Visibility Box Plot",
    x = "Visibility (miles)",
    y = "Wind Gust (mph)"
  ) +
  theme_bw()

render_and_save_plot(p, "12_wind_gust_vs_visibility_boxplot.png", width = 12, height = 8)
