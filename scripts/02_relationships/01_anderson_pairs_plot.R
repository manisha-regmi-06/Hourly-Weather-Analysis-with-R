# Pairs plot (Anderson-style) comparing hour, temperature, and dew point by origin.

library(ggplot2)
library(GGally)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("origin", "hour", "temp", "dewp"))

p <- ggpairs(
  weather_data,
  columns = c("hour", "temp", "dewp"),
  mapping = aes(color = origin, alpha = 0.5)
) +
  ggtitle("Pairs Plot: Hour, Temperature, and Dew Point by Origin") +
  theme_bw()

render_and_save_plot(p, "08_anderson_pairs_plot.png", width = 10, height = 8)
