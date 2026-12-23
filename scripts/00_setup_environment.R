# 00_setup_environment.R
# Purpose:
#   Check and install the R packages required by this scRNA-seq workflow.
#
# Run this script once before running 01 and 02.

required_packages <- c(
  "Seurat",
  "dplyr",
  "ggplot2",
  "patchwork"
)

installed_packages <- rownames(installed.packages())

for (pkg in required_packages) {
  if (!pkg %in% installed_packages) {
    message("Installing missing package: ", pkg)
    install.packages(pkg)
  } else {
    message("Package already available: ", pkg)
  }
}

# Report the R and Seurat versions for reproducibility
message("R version: ", R.version.string)
suppressPackageStartupMessages(library(Seurat))
message("Seurat version: ", as.character(packageVersion("Seurat")))