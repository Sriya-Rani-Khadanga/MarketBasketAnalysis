# =============================================================================
# PHASE 2: DATA PREPARATION
# =============================================================================
# PROJECT   : Market Basket Analysis using R Programming
# TOPIC     : Association Rule Mining with Apriori Algorithm
# DATASET   : Groceries (built-in via 'arules' package)
# LIBRARIES : arules, arulesViz
# =============================================================================

cat("\n\n--- PHASE 2: DATA PREPARATION ---\n")

# Load required libraries
suppressPackageStartupMessages({
  library(arules)
  library(arulesViz)
})

# Ensure Groceries dataset is loaded
if (!exists("Groceries")) {
  data("Groceries")
}

# The Groceries dataset is ALREADY in transaction format.
# In a real-world scenario, you would clean and convert raw CSV data.
# Here we verify data quality and prepare for analysis.

# -----------------------------------------------------------------------------
# Step 2.1 — Verify Data Quality
# -----------------------------------------------------------------------------

# Check for any NA/empty transactions (should be 0 for Groceries)
cat("\nNumber of transactions with 0 items (empty baskets):", sum(size(Groceries) == 0), "\n")

# Check total number of item purchases across all transactions
total_item_purchases <- sum(size(Groceries))
cat("Total item purchases across all transactions:", total_item_purchases, "\n")
# Expected: ~43,367 total item-transaction pairs

# Density: percentage of matrix cells that are non-zero
density_val <- sum(as(Groceries, "matrix")) / (nrow(Groceries) * ncol(Groceries))
cat("Matrix Density:", round(density_val, 6), "\n")
# ~0.026 means the dataset is 97.4% sparse (most items not in most baskets)

# -----------------------------------------------------------------------------
# Step 2.2 — Data Quality Checks
# -----------------------------------------------------------------------------

# Check for duplicate transactions
cat("\n--- Data Quality Checks ---\n")
duplicate_count <- sum(duplicated(Groceries))
cat("Number of duplicate transactions:", duplicate_count, "\n")

# Check transaction size distribution details
size_dist <- table(size(Groceries))
cat("Transaction size distribution:\n")
print(size_dist[1:10])  # Show first 10 sizes

# Identify items with very low frequency (potential noise)
low_freq_items <- itemFrequency(Groceries, type = "absolute") < 5
cat("Items appearing in fewer than 5 transactions:", sum(low_freq_items), "\n")

if (sum(low_freq_items) > 0) {
  cat("Low frequency items:\n")
  low_freq_names <- names(low_freq_items)[low_freq_items]
  print(low_freq_names)
}

# -----------------------------------------------------------------------------
# Step 2.3 — (Optional) How to Load Real-World Data
# -----------------------------------------------------------------------------
# If you had your own CSV file, here's how you'd convert it:
#
# FORMAT 1: Basket format (each row = one transaction, items separated by comma)
# Example CSV row: "milk, bread, butter"
# tr <- read.transactions("grocery_data.csv", format = "basket", sep = ",")
#
# FORMAT 2: Single format (two columns: TransactionID, Item)
# Example CSV: "T001, milk"  "T001, bread"  "T002, yogurt"
# tr <- read.transactions("grocery_data.csv",
#                          format = "single",
#                          cols = c("TransactionID", "Item"))

cat("\n--- Real-World Data Loading Examples ---\n")
cat("# Basket format example:\n")
cat("tr <- read.transactions('grocery_data.csv', format = 'basket', sep = ',')\n\n")

cat("# Single format example:\n")
cat("tr <- read.transactions('grocery_data.csv',\n")
cat("                     format = 'single',\n")
cat("                     cols = c('TransactionID', 'Item'))\n\n")

# -----------------------------------------------------------------------------
# Step 2.4 — Data Preparation Summary
# -----------------------------------------------------------------------------

# Create data quality report
quality_report <- list(
  total_transactions = nrow(Groceries),
  total_items = ncol(Groceries),
  total_purchases = total_item_purchases,
  matrix_density = density_val,
  empty_transactions = sum(size(Groceries) == 0),
  duplicate_transactions = duplicate_count,
  low_frequency_items = sum(low_freq_items),
  avg_basket_size = mean(size(Groceries)),
  median_basket_size = median(size(Groceries)),
  max_basket_size = max(size(Groceries)),
  min_basket_size = min(size(Groceries))
)

# Store quality report for later use
assign("data_quality_report", quality_report, envir = .GlobalEnv)

cat("\n--- Data Quality Summary ---\n")
cat("Total Transactions:", quality_report$total_transactions, "\n")
cat("Total Unique Items:", quality_report$total_items, "\n")
cat("Total Item Purchases:", quality_report$total_purchases, "\n")
cat("Matrix Density:", round(quality_report$matrix_density, 6), "\n")
cat("Average Basket Size:", round(quality_report$avg_basket_size, 2), "\n")
cat("Median Basket Size:", quality_report$median_basket_size, "\n")
cat("Basket Size Range:", quality_report$min_basket_size, "to", quality_report$max_basket_size, "\n")
cat("Empty Transactions:", quality_report$empty_transactions, "\n")
cat("Duplicate Transactions:", quality_report$duplicate_transactions, "\n")
cat("Low Frequency Items (<5 occurrences):", quality_report$low_frequency_items, "\n")

cat("\nData preparation complete. Dataset is ready for analysis.\n")
cat("Transactions:", nrow(Groceries), "| Unique Items:", ncol(Groceries), "\n")

cat("\n=== PHASE 2 COMPLETE ===\n")
cat("Data quality report stored in global environment.\n\n")
