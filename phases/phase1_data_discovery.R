# =============================================================================
# PHASE 1: DATA DISCOVERY & UNDERSTANDING
# =============================================================================
# PROJECT   : Market Basket Analysis using R Programming
# TOPIC     : Association Rule Mining with Apriori Algorithm
# DATASET   : Groceries (built-in via 'arules' package)
# LIBRARIES : arules, arulesViz
# =============================================================================

# -----------------------------------------------------------------------------
# Step 1.1 — Install and Load Required Libraries
# -----------------------------------------------------------------------------
# NOTE: Run install.packages() only once. Comment it out after first run.

# install.packages("arules")      # Mining Association Rules
# install.packages("arulesViz")   # Visualizing Association Rules

suppressPackageStartupMessages({
  library(arules)      # Loads arules package
  library(arulesViz)   # Loads arulesViz package
})

cat("=========================================\n")
cat(" Market Basket Analysis using R\n")
cat("=========================================\n\n")

# -----------------------------------------------------------------------------
# Step 1.2 — Load the Groceries Dataset
# -----------------------------------------------------------------------------
# The Groceries dataset is bundled with the 'arules' package.
# It contains 9,835 real-world supermarket transactions with 169 unique items.

data("Groceries")

cat("Dataset loaded successfully!\n\n")

# -----------------------------------------------------------------------------
# Step 1.3 — Understand the Dataset Structure
# -----------------------------------------------------------------------------

# Check the class/type of the object
cat("--- Class of Dataset ---\n")
print(class(Groceries))
# Expected Output: "transactions"
# This is a special sparse matrix format used by arules

# View dimensions: rows = transactions, columns = items
cat("\n--- Dimensions (Transactions x Items) ---\n")
print(dim(Groceries))
# Expected Output: [1] 9835  169
# → 9,835 shopping trips with 169 unique product types

# Detailed summary of the dataset
cat("\n--- Dataset Summary ---\n")
print(summary(Groceries))
# Summary shows:
#   - Total transactions and items
#   - Most frequent items
#   - Distribution of basket sizes (1 item to 32 items per basket)
#   - Density: how full the sparse matrix is (~2.6%)

# -----------------------------------------------------------------------------
# Step 1.4 — Inspect Raw Transactions
# -----------------------------------------------------------------------------

cat("\n--- First 10 Transactions (Raw Baskets) ---\n")
inspect(head(Groceries, 10))
# Each row is one customer's shopping basket
# Example:
#   Transaction 1: citrus fruit, semi-finished bread, margarine, ready soups
#   Transaction 2: tropical fruit, yogurt, coffee

# View all unique item names in the dataset
cat("\n--- All 169 Unique Item Labels ---\n")
items_list <- itemLabels(Groceries)
print(items_list)
# These are all grocery products like: "whole milk", "yogurt", "rolls/buns" etc.

# Distribution of basket sizes
cat("\n--- Basket Size Distribution Summary ---\n")
basket_sizes <- size(Groceries)
print(summary(basket_sizes))
# Min basket size = 1 item
# Median basket size = 3 items
# Mean basket size = ~4.4 items
# Max basket size = 32 items

# -----------------------------------------------------------------------------
# Step 1.5 — Item Frequency Analysis
# -----------------------------------------------------------------------------

# Relative frequency = proportion of transactions containing each item
cat("\n--- Top 10 Items by Relative Frequency ---\n")
top_items <- sort(itemFrequency(Groceries, type = "relative"), decreasing = TRUE)
print(round(top_items[1:10], 4))
# Expected Output (top 5):
#   whole milk       : 0.2555  → appears in 25.55% of all transactions
#   other vegetables : 0.1935  → appears in 19.35% of all transactions
#   rolls/buns       : 0.1839  → 18.39%
#   soda             : 0.1744  → 17.44%
#   yogurt           : 0.1395  → 13.95%

# Absolute frequency = raw count of transactions containing each item
cat("\n--- Top 10 Items by Absolute Count ---\n")
top_abs <- sort(itemFrequency(Groceries, type = "absolute"), decreasing = TRUE)
print(top_abs[1:10])
# whole milk appears in 2,513 out of 9,835 transactions

# Store key variables for use in other phases
assign("dataset_info", list(
  transactions = nrow(Groceries),
  items = ncol(Groceries),
  density = sum(as(Groceries, "matrix")) / (nrow(Groceries) * ncol(Groceries)),
  top_items_relative = top_items[1:10],
  top_items_absolute = top_abs[1:10],
  basket_sizes = basket_sizes
), envir = .GlobalEnv)

cat("\n=== PHASE 1 COMPLETE ===\n")
cat("Key metrics stored in global environment for later phases.\n\n")
