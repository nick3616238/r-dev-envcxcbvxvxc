# mlba_local: Local Reconstruction of mlba Package

## Problem

The `mlba` package, which contains datasets for MS3313 Final Exam, is no longer available on CRAN. It appears to have been archived many years ago and is not available in any online repository or historical snapshot.

## Solution

This directory contains a minimal mlba package reconstruction that can be installed locally. When you `library(mlba)`, it will load without errors (though the actual datasets still need to be provided).

## Setup Instructions

### 1. Install the local mlba package

From the R console or a Terminal:

```r
# Install from local directory
install.packages("/workspaces/r-dev-env/mlba_local", repos = NULL, type = "source")
```

Or from command line:

```bash
cd /workspaces/r-dev-env/mlba_local
R CMD INSTALL .
```

### 2. Obtain the datasets

You need to get the 7 required datasets from one of these sources:

**Option A: From your course materials**
- Check your course website, Canvas, or course materials for data files
- Look for files named: `Airfares.csv`, `FlightDelays.csv`, etc.

**Option B: From public repositories**
- **UCI Machine Learning Repository**: https://archive.ics.uci.edu/ml/datasets/
- **Kaggle Datasets**: https://www.kaggle.com/datasets
- These are classic business analytics datasets that may be publicly available

**Option C: Contact your instructor**
- Ask your instructor for the mlba dataset files or links to where they can be downloaded

### 3. Convert datasets to .rda format

Once you have the CSV or other format files, convert them to R's `.rda` (R data) format:

```r
# Example: Convert CSV to .rda
Airfares <- read.csv("path/to/Airfares.csv")
save(Airfares, file = "~/.local/lib/R/site-library/mlba/data/Airfares.rda")

# Repeat for each dataset:
# - Airfares
# - FlightDelays
# - Universities
# - Tayko
# - CharlesBookClub
# - EastWestAirlinesCluster
# - Banks
```

### 4. Verify installation

Test that the package loads correctly:

```r
library(mlba)
data(Airfares)  # This should load the Airfares dataset
head(Airfares)
```

## Required Datasets

The MS3313 Final Exam expects these datasets:

| Dataset Name | Dimensions | Variables |
|---|---|---|
| Airfares | 638 routes | 18 |
| FlightDelays | 2,201 flights | 13 |
| Universities | 1,302 universities | 20 |
| Tayko | 2,000 customers | 25 |
| CharlesBookClub | 4,000 members | 24 |
| EastWestAirlinesCluster | 3,999 flyers | 12 |
| Banks | 20 banks | 5 |

## Using in Jupyter Notebook

Your MS3313_Final_Exam.ipynb should now work with:

```r
library(mlba)
data(Airfares)  # Load individual dataset
# or access via:
air.df <- Airfares
```

## If you still get "object not found" errors

This means the `.rda` files are not in the correct location. You can manually place them:

```bash
# Get the library path
Rscript -e "cat(file.path(.libPaths()[1], 'mlba', 'data'))"

# Place your .rda files in that directory
```

Then reload R:

```r
# Restart R and try again
library(mlba)
data(Airfares)
```

## Troubleshooting

**Q: "object 'X_air' not found" in notebook**  
A: Make sure you've called `data(Airfares)` first to load the dataset into memory

**Q: "there is no package called 'mlba'"**  
A: Run `install.packages("/workspaces/r-dev-env/mlba_local", repos = NULL, type = "source")`

**Q: "Data object not found" even after loading package**  
A: The `.rda` files are missing. See section 2-3 above for how to obtain and convert them

## References

- MS3313 Course Materials
- Original CRAN mlba Package (archived): https://cran.r-project.org/web/packages/mlba/
