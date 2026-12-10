# Bar plot of high dew point values (> 60 °F) grouped by airport origin.

library(ggplot2)
library(dplyr)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("origin", "dewp"))
high_dewp <- weather_data %>% filter(dewp > 60)

p <- ggplot(high_dewp, aes(x = factor(dewp), fill = factor(origin))) +
  geom_bar() +
  scale_fill_hue(c = 45, name = "Origin") +
  labs(
    title = "High Dew Point (> 60 °F) Frequency by Origin",
    x = "Dew Point (°F)",
    y = "Frequency"
  ) +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

render_and_save_plot(p, "03_dewpoint_bar_plot.png", width = 11, height = 6)
