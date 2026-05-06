#!/usr/bin/env Rscript
# Setup script to create a local mlba environment for MS3313 Final Exam
# This creates a minimal mlba-substitute with data loading utilities

cat("Creating minimal mlba environment...\n")

# Create mlba package directory structure
mlba_dir <- file.path(Sys.getenv("HOME"), ".local", "share", "R", "mlba")
data_dir <- file.path(mlba_dir, "data")
dir.create(data_dir, recursive = TRUE, showWarnings = FALSE)

# Create mlba namespace file
cat("
# Minimal mlba stub for MS3313 Final Exam
# This package provides dataset loading utilities

.Datasets <- list(
  Airfares = 'Airfares (638 routes × 18 variables)',
  FlightDelays = 'FlightDelays (2,201 flights × 13 variables)',
  Universities = 'Universities (1,302 universities × 20 variables)',
  Tayko = 'Tayko (2,000 catalog customers × 25 variables)',
  CharlesBookClub = 'CharlesBookClub (4,000 members × 24 variables)',
  EastWestAirlinesCluster = 'EastWestAirlinesCluster (3,999 frequent-flyers × 12 variables)',
  Banks = 'Banks (20 banks × 5 variables)'
)

# Helper function to load datasets
load_mlba_dataset <- function(name) {
  available <- names(.Datasets)
  if (!(name %in% available)) {
    stop('Unknown dataset: ', name, 
         '\\nAvailable datasets: ', paste(available, collapse = ', '))
  }
  
  dataset_file <- file.path(
    Sys.getenv('HOME'), '.local/share/R/mlba/data',
    paste0(name, '.rda')
  )
  
  if (file.exists(dataset_file)) {
    load(dataset_file, envir = parent.frame())
    cat('Loaded:', name, '-', .Datasets[[name]], '\\n')
    return(invisible(NULL))
  } else {
    stop('Dataset file not found: ', name, '\\n',
         'Please download datasets from course materials or ',
         'place .rda files in: ', dirname(dataset_file))
  }
}
", file = file.path(mlba_dir, "mlba_stub.R")
)

cat("✓ Minimal mlba environment created at:", mlba_dir, "\n\n")

cat("IMPORTANT: To complete setup:\n")
cat("1. Install missing datasets. You can obtain them from:\n")
cat("   - Your course materials/website\n")
cat("   - UCI Machine Learning Repository\n")
cat("   - Kaggle datasets\n\n")

cat("2. Place .rda or .Rdata files in:", data_dir, "\n\n")

cat("3. Add this to your R startup file (~/.Rprofile):\n")
cat("   source('~/.local/share/R/mlba/mlba_stub.R')\n\n")

cat("4. Modify your notebook to add:\n")
cat("   source('~/.local/share/R/mlba/mlba_stub.R')\n")
cat("   # Then use: get(load_mlba_dataset('Airfares'))\n\n")

# Create a download helper script
download_script <- '#!/bin/bash
# Helper to download datasets from public sources if available
# Note: These are educational datasets from business analytics courses

echo "Attempting to download mlba datasets..."
echo "This may not work for all datasets if they are not publicly available."

DEST="$HOME/.local/share/R/mlba/data"
mkdir -p "$DEST"

# Note: You will need to provide the actual download links or
# obtain these from your course instructor/materials
# Below are placeholders for common dataset sources

echo "Please obtain the following datasets from your course:"
echo "- Airfares.rda or Airfares.csv"
echo "- FlightDelays.rda or FlightDelays.csv"
echo "- Universities.rda or Universities.csv"
echo "- Tayko.rda or Tayko.csv"
echo "- CharlesBookClub.rda or CharlesBookClub.csv"
echo "- EastWestAirlinesCluster.rda or EastWestAirlinesCluster.csv"  
echo "- Banks.rda or Banks.csv"
echo ""
echo "Then place them in: $DEST"
'

cat(download_script, file = file.path(mlba_dir, "download-datasets.sh"))
system(paste("chmod +x", file.path(mlba_dir, "download-datasets.sh")))

cat("Created download helper script at:", file.path(mlba_dir, "download-datasets.sh"), "\n")
