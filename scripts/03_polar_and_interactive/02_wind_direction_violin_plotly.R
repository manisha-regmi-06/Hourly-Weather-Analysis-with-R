# Interactive Plotly violin plot of wind direction when temperature exceeds 70 °F.

library(dplyr)
library(plotly)

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R", "../../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

weather_data <- load_weather_data(required_cols = c("origin", "temp", "wind_dir"))
warm_weather <- weather_data %>% filter(temp > 70)

fig <- warm_weather %>%
  plot_ly(
    x = ~wind_dir,
    y = ~origin,
    color = ~origin,
    type = "violin",
    box = list(visible = TRUE, width = 0.4),
    meanline = list(visible = TRUE)
  ) %>%
  layout(
    title = "Wind Direction Violin Plot (Temperature > 70 °F)",
    xaxis = list(title = "Wind Direction (degrees)"),
    yaxis = list(title = "Origin")
  )

render_and_save_widget(fig, "16_wind_direction_violin.html")
