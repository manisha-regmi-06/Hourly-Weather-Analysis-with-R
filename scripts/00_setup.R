# One-time setup script to install required CRAN packages for this project.
# Run this once before executing the analysis scripts:
#   Rscript scripts/00_setup.R

required_packages <- c(
  "jsonlite",
  "languageserver",
  "ggplot2",
  "dplyr",
  "GGally",
  "plotly",
  "htmlwidgets",
  "viridisLite"
)

missing_packages <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing_packages) == 0) {
  message("All required packages are already installed.")
} else {
  target_lib <- .libPaths()[1]
  if (file.access(target_lib, 2) != 0) {
    user_lib <- Sys.getenv("R_LIBS_USER")
    if (nzchar(user_lib)) {
      dir.create(user_lib, recursive = TRUE, showWarnings = FALSE)
      .libPaths(c(user_lib, .libPaths()))
      target_lib <- user_lib
    }
  }
  message("Installing missing packages into: ", target_lib)
  message("Packages: ", paste(missing_packages, collapse = ", "))
  install.packages(
    missing_packages,
    lib = target_lib,
    repos = "https://cloud.r-project.org"
  )
}

# Optional: httpgd enables a smooth live plot viewer inside VS Code.
if (!requireNamespace("httpgd", quietly = TRUE)) {
  message(
    "Tip: You can optionally install 'httpgd' for an enhanced VS Code plot viewer:\n",
    "  install.packages('httpgd')"
  )
}
