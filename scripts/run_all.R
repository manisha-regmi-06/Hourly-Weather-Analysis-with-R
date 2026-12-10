# Master runner script to generate all static and interactive visualizations.
# Run from the project root directory:
#   Rscript scripts/run_all.R

utils_path <- Filter(file.exists, c("R/utils.R", "../R/utils.R"))[1]
if (is.na(utils_path)) stop("Cannot find R/utils.R. Run from the project root directory.")
source(utils_path)

root <- find_project_root()

script_dirs <- c(
  file.path(root, "scripts", "01_distributions"),
  file.path(root, "scripts", "02_relationships"),
  file.path(root, "scripts", "03_polar_and_interactive")
)

all_scripts <- unlist(lapply(script_dirs, function(d) {
  sort(list.files(d, pattern = "\\.R$", full.names = TRUE))
}))

message("Running ", length(all_scripts), " visualization scripts...")

failures <- character(0)
for (script_path in all_scripts) {
  rel_name <- sub(paste0("^", root, "/"), "", normalizePath(script_path, winslash = "/"))
  message("\n==> Executing: ", rel_name)
  tryCatch(
    source(script_path, local = new.env(parent = globalenv())),
    error = function(e) {
      warning("Failed in ", rel_name, ": ", conditionMessage(e))
      failures <<- c(failures, rel_name)
    }
  )
}

if (length(failures) == 0) {
  message("\nAll ", length(all_scripts), " scripts completed successfully.")
} else {
  stop("Completed with errors in: ", paste(failures, collapse = ", "))
}
