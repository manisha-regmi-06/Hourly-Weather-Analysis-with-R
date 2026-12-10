# Hourly Weather Data Analysis with R

Exploratory data analysis and visualization of **17,412 hourly weather observations** (2013) from New York City airports (**JFK** and **LGA**) using **R**, **ggplot2**, **GGally**, and **Plotly**.

---

## Project Structure

```text
.
├── .vscode/
│   ├── extensions.json                                 # Recommends the VS Code R extension
│   └── settings.json                                   # Workspace R & formatting settings
├── data/
│   └── hourly_weather_data.csv                         # 17,412 hourly weather records (15 columns)
├── output/
│   ├── plots/                                          # Exported static PNG charts (generated on run)
│   └── interactive/                                    # Exported interactive Plotly HTML widgets
├── R/
│   └── utils.R                                         # Shared data loading, cleaning, and plot export helpers
├── scripts/
│   ├── 00_setup.R                                      # One-time CRAN package installer
│   ├── run_all.R                                       # Master runner for all 17 visualization scripts
│   ├── 01_distributions/
│   │   ├── 01_temperature_histogram.R
│   │   ├── 02_dewpoint_histogram.R
│   │   ├── 03_dewpoint_bar_plot.R
│   │   ├── 04_wind_direction_histogram.R
│   │   ├── 05_day_density_plot.R
│   │   ├── 06_humidity_density_plot.R
│   │   └── 07_visibility_bar_plot.R
│   ├── 02_relationships/
│   │   ├── 01_anderson_pairs_plot.R
│   │   ├── 02_wind_direction_vs_humidity.R
│   │   ├── 03_wind_gust_vs_humidity.R
│   │   ├── 04_pressure_vs_temperature_boxplot.R
│   │   ├── 05_wind_gust_vs_visibility_boxplot.R
│   │   ├── 06_wind_direction_vs_pressure_jitter_boxplot.R
│   │   └── 07_precipitation_vs_visibility_lollipop.R
│   └── 03_polar_and_interactive/
│       ├── 01_wind_direction_circular_barplot.R
│       ├── 02_wind_direction_violin_plotly.R
│       └── 03_temp_vs_humidity_animated_plotly.R
├── .gitignore
├── Hourly-Data-Analysis-with-R.Rproj
└── README.md
```

---

## Dataset Overview

The dataset (`data/hourly_weather_data.csv`) contains **17,412** hourly weather records from **JFK** and **LGA** during **2013**:

| Column | Description | Range / Values |
| :--- | :--- | :--- |
| `origin` | Weather station / airport code | `JFK`, `LGA` |
| `year`, `month`, `day`, `hour` | Observation timestamp components | `2013`, `1–12`, `1–31`, `0–23` |
| `temp` | Air temperature (°F) | `12.02 – 98.96` |
| `dewp` | Dew point (°F) | `-9.94 – 78.08` |
| `humid` | Relative humidity (%) | `12.74 – 100.00` |
| `wind_dir` | Wind direction (degrees) | `0 – 360` |
| `wind_speed` | Wind speed (mph) | `0 – 42.58` |
| `wind_gust` | Wind gust speed (mph) | `16.11 – 66.75` (contains `NA`s when no gusts recorded) |
| `precip` | Hourly precipitation (inches) | `0.00 – 0.82` |
| `pressure` | Sea-level atmospheric pressure (mbar) | `983.8 – 1042.1` |
| `visib` | Visibility (miles) | `0.00 – 10.00` |
| `time_hour` | Formatted timestamp string | `1/1/2013 1:00` – `12/31/2013` |

---

## Getting Started (RStudio, Posit Cloud, or VS Code)

### 1. Prerequisites

- **R** (version 4.1 or newer) from [CRAN](https://cran.r-project.org/), plus either:
  - **RStudio Desktop** / **[Posit Cloud](https://posit.cloud/)** — open `Hourly-Data-Analysis-with-R.Rproj`, or
  - **VS Code** — install the recommended **R** extension (`REditorSupport.r` from `.vscode/extensions.json`), and ensure R's `bin` folder is in your system `PATH`.

### 2. Install Project Dependencies

From the project root (in RStudio Console or VS Code terminal), run once:

```r
# In R / RStudio Console:
source("scripts/00_setup.R")
```
```bash
# Or from a terminal:
Rscript scripts/00_setup.R
```

Required CRAN packages: `jsonlite`, `languageserver`, `ggplot2`, `dplyr`, `GGally`, `plotly`, `htmlwidgets`, `viridisLite`.

### 3. Run the Analysis

- **In RStudio / Posit Cloud:** Open any script under `scripts/` and click **Source**, or run `source("scripts/run_all.R")` to generate all 17 charts.
- **In VS Code (interactive):** Open any `.R` file under `scripts/`, select all (`Ctrl+A`), and press `Ctrl+Enter`.
- **From any terminal:**
  ```bash
  # Single chart:
  Rscript scripts/01_distributions/01_temperature_histogram.R

  # All 17 charts:
  Rscript scripts/run_all.R
  ```

Generated PNG charts are saved to `output/plots/` and interactive Plotly widgets are saved as HTML files in `output/interactive/`.

---

## Visualizations Included

### Distributions (`scripts/01_distributions/`)
1. **Temperature Histogram** — Distribution of hourly temperatures (°F).
2. **Dew Point Histogram** — Distribution of dew point readings (°F).
3. **High Dew Point Bar Plot** — Frequency of dew points above 60 °F grouped by airport origin.
4. **Wind Direction Histogram** — Frequency distribution across 0°–360° compass bearings.
5. **Day Density Plot** — Observation density by day of month, faceted by airport origin.
6. **Humidity Density Plot** — Relative humidity density faceted across all 12 months.
7. **Average Daily Visibility Bar Plot** — Mean visibility by day of month shaded by average wind speed.

### Relationships & Comparisons (`scripts/02_relationships/`)
8. **Anderson-Style Pairs Plot** — `GGally::ggpairs` matrix for `hour`, `temp`, and `dewp` colored by `origin`.
9. **Wind Direction vs. Humidity** — Scatter plot with linear regression lines by airport origin.
10. **Humidity vs. Wind Gust** — Scatter plot with linear regression lines grouped by month.
11. **Pressure vs. Temperature Box Plot** — Sea-level pressure distributions binned across 10 °F temperature intervals.
12. **Wind Gust vs. Visibility Box Plot** — Wind gust distributions faceted by visibility level and colored by origin.
13. **Wind Direction vs. Pressure Jitter Box Plot** — Pressure distributions across 45° wind direction sectors with jittered points.
14. **Precipitation vs. Visibility Lollipop Plot** — Average visibility across precipitation levels up to 0.2 inches.

### Polar & Interactive (`scripts/03_polar_and_interactive/`)
15. **Wind Direction Circular Bar Plot** — Polar bar chart of average wind direction by day of month.
16. **Wind Direction Violin Plot (Plotly)** — Interactive violin and box plot of wind direction on warm hours (`temp > 70` °F).
17. **Temperature vs. Humidity Animated Scatter (Plotly)** — Interactive scatter plot animated across `hour` and faceted by `month`.

---

## Sample Visualizations

| Temperature Distribution | Hour, Temp & Dew Point Pairs Plot |
| :---: | :---: |
| ![Temperature Distribution](output/plots/01_temperature_histogram.png) | ![Pairs Plot](output/plots/08_anderson_pairs_plot.png) |

| Pressure by Wind Direction Sector | Circular Bar Plot of Wind Direction |
| :---: | :---: |
| ![Pressure vs Wind Direction](output/plots/13_wind_direction_vs_pressure_jitter_boxplot.png) | ![Circular Bar Plot](output/plots/15_wind_direction_circular_barplot.png) |
