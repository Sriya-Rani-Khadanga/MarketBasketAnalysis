# Installation Guide

## Prerequisites
This project requires R and RStudio to be installed on your system.

## R Installation
1. Download R from: https://cran.r-project.org/
2. Install R following the installation wizard
3. (Optional) Download and install RStudio from: https://www.rstudio.com/products/rstudio/download/

## Package Installation
Once R is installed, open R or RStudio and run the following commands:

```r
# Install required packages
install.packages(c("arules", "arulesViz"))

# Verify installation
library(arules)
library(arulesViz)
```

## Running the Analysis
After installation, you can run the complete analysis:

### Option 1: Run Complete Pipeline
```r
# Set working directory to the project folder
setwd("path/to/marketBasket")

# Run the complete analysis
source("market_basket_analysis.R")
```

### Option 2: Run Individual Phases
```r
# Set working directory to the project folder
setwd("path/to/marketBasket")

# Run phases individually
source("phases/phase1_data_discovery.R")
source("phases/phase2_data_preparation.R")
source("phases/phase3_data_visualization.R")
source("phases/phase4_apriori.R")
source("phases/phase5_rule_visualization.R")
source("phases/phase6_business_insights.R")
```

## Troubleshooting

### Common Issues
1. **Package Installation Errors**: 
   - Ensure you have internet connection
   - Try installing packages one at a time
   - On Windows, you may need to install Rtools

2. **Permission Errors**:
   - Run R/RStudio as administrator
   - Ensure the project folder has write permissions

3. **Memory Issues**:
   - The analysis uses ~50MB of RAM
   - Close other applications if needed

### Windows-Specific Notes
- Rscript may not be in PATH by default
- Use RStudio GUI for easier execution
- Output files will be created in the project folder

## Output Structure
After running the analysis, you will find:
- `output/plots/` - All visualization PNG files
- `output/results/` - Text files with analysis results
- Console output with real-time progress and insights

## System Requirements
- R version 3.6.0 or higher
- Minimum 2GB RAM
- 500MB disk space for outputs
- Internet connection for package installation
