# Lollipop plot of average visibility across precipitation levels.

library(ggplot2)
library(dplyr)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("precip", "visib"))

precip_summary <- weather_data %>%
  filter(precip <= 0.2) %>%
  group_by(precip) %>%
  summarise(avg_visib = mean(visib), .groups = "drop")

p <- ggplot(precip_summary, aes(x = precip, y = avg_visib)) +
  geom_segment(aes(x = precip, xend = precip, y = 0, yend = avg_visib), color = "grey60") +
  geom_point(color = "orange", size = 3.5) +
  xlim(0.0, 0.2) +
  ylim(0.0, 10.0) +
  labs(
    title = "Lollipop Plot: Precipitation vs. Average Visibility",
    x = "Precipitation (inches)",
    y = "Average Visibility (miles)"
  ) +
  theme_light() +
  theme(
    panel.grid.major.x = element_blank(),
    panel.border = element_blank(),
    axis.ticks.x = element_blank()
  )

render_and_save_plot(p, "14_precipitation_vs_visibility_lollipop.png")
