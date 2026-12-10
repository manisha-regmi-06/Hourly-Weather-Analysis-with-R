# Shared utility functions for loading, cleaning, and saving weather plots.

#' Locate the project root directory by searching upward for the data file.
#'
#' @param marker Relative path expected inside the project root.
#' @return Normalized path to the project root directory.
find_project_root <- function(marker = file.path("data", "hourly_weather_data.csv")) {
  candidates <- c(".", "..", file.path("..", ".."), file.path("..", "..", ".."))
  for (dir_path in candidates) {
    if (file.exists(file.path(dir_path, marker))) {
      return(normalizePath(dir_path, winslash = "/", mustWork = TRUE))
    }
  }
  stop(
    "Could not locate '", marker, "'. ",
    "Please run scripts from the project root directory."
  )
}

#' Load and clean the hourly weather dataset.
#'
#' @param required_cols Character vector of column names that must be non-NA.
#'   If NULL, drops rows with any NA across all columns via na.omit().
#' @param deduplicate Logical; whether to remove exact duplicate rows.
#' @return A cleaned data.frame containing the hourly weather observations.
load_weather_data <- function(required_cols = NULL, deduplicate = TRUE) {
  root <- find_project_root()
  csv_path <- file.path(root, "data", "hourly_weather_data.csv")

  raw_data <- read.csv(
    csv_path,
    header = TRUE,
    sep = ",",
    stringsAsFactors = FALSE
  )

  if (is.null(required_cols)) {
    cleaned <- na.omit(raw_data)
  } else {
    missing_cols <- setdiff(required_cols, names(raw_data))
    if (length(missing_cols) > 0) {
      stop("Unknown column(s) requested: ", paste(missing_cols, collapse = ", "))
    }
    keep_rows <- complete.cases(raw_data[, required_cols, drop = FALSE])
    cleaned <- raw_data[keep_rows, , drop = FALSE]
  }

  if (deduplicate) {
    cleaned <- cleaned[!duplicated(cleaned), , drop = FALSE]
  }

  rownames(cleaned) <- NULL
  cleaned
}

#' Display a ggplot object and save it to output/plots/.
#'
#' @param plot_obj A ggplot object.
#' @param filename Output PNG filename (e.g., "temperature_histogram.png").
#' @param width Image width in inches.
#' @param height Image height in inches.
#' @param dpi Image resolution in dots per inch.
render_and_save_plot <- function(plot_obj, filename, width = 9, height = 6, dpi = 300) {
  print(plot_obj)

  root <- find_project_root()
  out_dir <- file.path(root, "output", "plots")
  if (!dir.exists(out_dir)) {
    dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  }

  out_path <- file.path(out_dir, filename)
  ggplot2::ggsave(
    filename = out_path,
    plot = plot_obj,
    width = width,
    height = height,
    dpi = dpi,
    bg = "white"
  )
  message("Saved plot to: ", out_path)
  invisible(out_path)
}

#' Display an interactive plotly widget and optionally save it as HTML.
#'
#' @param widget A plotly / htmlwidget object.
#' @param filename Output HTML filename (e.g., "wind_direction_violin.html").
render_and_save_widget <- function(widget, filename) {
  if (interactive()) {
    print(widget)
  }

  if (requireNamespace("htmlwidgets", quietly = TRUE)) {
    root <- find_project_root()
    out_dir <- file.path(root, "output", "interactive")
    if (!dir.exists(out_dir)) {
      dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
    }
    out_path <- file.path(out_dir, filename)
    htmlwidgets::saveWidget(widget, file = out_path, selfcontained = FALSE)
    message("Saved interactive widget to: ", out_path)
  } else {
    message("Install 'htmlwidgets' to export interactive plots to HTML.")
  }

  invisible(widget)
}
