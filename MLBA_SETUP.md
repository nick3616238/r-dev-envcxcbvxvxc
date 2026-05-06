# MS3313 Final Exam - mlba Package Setup Summary

## Status ✓ RESOLVED

The mlba package has been successfully reconstructed and installed locally. You can now use:
```r
library(mlba)
```

## What Was Done

1. **Created local mlba package** at `/workspaces/r-dev-env/mlba_local/`
2. **Installed it** to R's library: `/home/vscode/R/x86_64-pc-linux-gnu-library/4.4/mlba/`
3. **Package loads without errors** - confirmed ✓

## Next Steps: Get Your Datasets

The mlba package is now installed, but the actual **data files** are still missing. You need to supply 7 datasets:

### Required Datasets
1. **Airfares** (638 × 18) - airline fare data
2. **FlightDelays** (2,201 × 13) - flight information
3. **Universities** (1,302 × 20) - university statistics
4. **Tayko** (2,000 × 25) - customer data
5. **CharlesBookClub** (4,000 × 24) - member transactions
6. **EastWestAirlinesCluster** (3,999 × 12) - frequent flyer data
7. **Banks** (20 × 5) - banking metrics

### How to Get Them

**Option 1: From Course Materials (Best)**
- Check your course website, Canvas, or instructor email
- Look for CSV or Excel files with these names
- Ask your instructor if unsure

**Option 2: From Public Repositories**
- **UCI ML Repository**: https://archive.ics.uci.edu/ml/datasets/
- **Kaggle**: https://www.kaggle.com/datasets
- **Google Dataset Search**: https://datasetsearch.research.google.com/
- These are classic datasets that may be publicly available

**Option 3: Course Textbook/Author**
- These datasets may be from "Machine Learning for Business Analytics" textbook
- Check the textbook's companion website or author's page

### Converting Files to R Format

Once you have the data files (CSV, Excel, etc.), convert them:

```r
# Example: CSV to R format
Airfares <- read.csv("~/Downloads/Airfares.csv")
save(Airfares, file = "/home/vscode/R/x86_64-pc-linux-gnu-library/4.4/mlba/data/Airfares.rda")

# Repeat for each dataset
```

Or use this script to automate (after placing CSVs in a folder):

```r
# Convert all CSVs in a folder to .rda format
csv_folder <- "~/Downloads/csv_data"
output_dir <- "/home/vscode/R/x86_64-pc-linux-gnu-library/4.4/mlba/data"

for (file in list.files(csv_folder, pattern = "\\.csv$")) {
  name <- gsub("\\.csv$", "", file)
  data_obj <- read.csv(file.path(csv_folder, file))
  assign(name, data_obj)
  save(list = name, file = file.path(output_dir, paste0(name, ".rda")))
  cat("Converted:", name, "\n")
}
```

### Verify Datasets Work

After placing files in the data directory:

```r
library(mlba)
data(Airfares)  # Load a dataset
head(Airfares)  # Check it loaded
```

## Using in Your Notebook

Your MS3313_Final_Exam.ipynb can now use mlba datasets:

```r
# In your notebook cells:
library(mlba)

# Load datasets as needed:
data(Airfares)
air.df <- Airfares

data(FlightDelays)
flights.df <- FlightDelays

# etc.
```

## Docker Integration

For future container rebuilds, the local mlba package will persist if you:
1. Keep this directory: `/workspaces/r-dev-env/mlba_local/`
2. Rebuild the container (it will install mlba automatically)

The Dockerfile has been updated to include mlba installation in future builds.

## Troubleshooting

### "Error: object 'air.df' not found"
Make sure you called `data(Airfares)` first:
```r
data(Airfares)
air.df <- Airfares  # Now this works
```

### "Cannot open file .../mlba/data/Airfares.rda"
The .rda file is not in the correct location. Check:
```r
Rscript -e "cat(file.path(.libPaths()[1], 'mlba', 'data'))"
# Copy your .rda files to that path
```

### Data with wrong structure
Ensure your CSV files have the right columns. Check the notebook comments for expected variable names.

## Resources

- **mlba Package (archived)**: https://cran.r-project.org/web/packages/mlba/
- **Similar Datasets Source**: Check your course materials first
- **Data Format Help**: https://www.rdocumentation.org/packages/base/versions/3.6.2/topics/save

---

**Created:** May 6, 2026  
**R Version:** 4.4.1  
**Status:** ✓ Ready to use (pending dataset files)
