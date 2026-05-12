# =============================================================================
# PHASE 3: DATA VISUALIZATION
# =============================================================================
# PROJECT   : Market Basket Analysis using R Programming
# TOPIC     : Association Rule Mining with Apriori Algorithm
# DATASET   : Groceries (built-in via 'arules' package)
# LIBRARIES : arules, arulesViz
# =============================================================================

cat("\n\n--- PHASE 3: DATA VISUALIZATION ---\n")

# Load required libraries
suppressPackageStartupMessages({
  library(arules)
  library(arulesViz)
})

# Ensure Groceries dataset is loaded
if (!exists("Groceries")) {
  data("Groceries")
}

# Create output directory if it doesn't exist
if (!dir.exists("output/plots")) {
  dir.create("output/plots", recursive = TRUE)
}

# Visualization 1 — Top 20 Most Frequent Items (Relative Frequency)
# This bar chart helps identify the most popular products in the store.
cat("\nGenerating Plot 1: Top 20 Item Frequency (Relative)...\n")

png("output/plots/plot1_top20_items_relative.png", width = 800, height = 600, res = 100)
itemFrequencyPlot(
  Groceries,
  topN  = 20,                          # Show top 20 items
  type  = "relative",                  # Show proportion (0 to 1)
  col   = "steelblue",                 # Bar color
  main  = "Top 20 Most Frequent Grocery Items\n(Relative Frequency)",
  xlab  = "Grocery Items",
  ylab  = "Relative Frequency (Proportion of Transactions)",
  las   = 2,                           # Rotate x-axis labels vertically
  cex.names = 0.75                     # Shrink item name font slightly
)
dev.off()

# Interpretation:
# - "whole milk" towers above all others at ~25.5%
# - The gap between whole milk and other items is large
# - Items like yogurt, rolls/buns are the next most common
# - Most items appear in fewer than 10% of transactions

# Visualization 2 — Items with Support >= 10%
cat("Generating Plot 2: Items with Support >= 10%...\n")

png("output/plots/plot2_items_support_10percent.png", width = 800, height = 600, res = 100)
itemFrequencyPlot(
  Groceries,
  support = 0.10,                      # Only show items in ≥10% of transactions
  type    = "relative",
  col     = "tomato",
  main    = "Grocery Items with Support >= 10%",
  xlab    = "Items",
  ylab    = "Relative Frequency",
  las     = 2,
  cex.names = 0.8
)
dev.off()

# Interpretation:
# Only about 8 items meet this 10% threshold, confirming that most items
# are bought by a minority of customers. These 8 items form the "core"
# of the grocery store's business.

# Visualization 3 — Basket Size Distribution
cat("Generating Plot 3: Basket Size Distribution...\n")

basket_sizes_table <- table(size(Groceries))

png("output/plots/plot3_basket_size_distribution.png", width = 800, height = 600, res = 100)
barplot(
  basket_sizes_table,
  main  = "Distribution of Basket Sizes\n(Number of Items per Transaction)",
  xlab  = "Number of Items in Basket",
  ylab  = "Number of Transactions",
  col   = "mediumpurple",
  border = "white"
)
abline(h = 0)
dev.off()

# Interpretation:
# - Most customers buy 1–5 items (single-purpose shopping trips)
# - The distribution is right-skewed: few customers have very large baskets
# - Large baskets (15+ items) represent weekly grocery runs

# Visualization 4 — Item Frequency Heatmap (Top 30 Items)
cat("Generating Plot 4: Item Frequency Heatmap (Top 30 Items)...\n")

# Get top 30 items by frequency
top30_items <- sort(itemFrequency(Groceries, type = "relative"), decreasing = TRUE)[1:30]
top30_names <- names(top30_items)

# Create a binary matrix for top 30 items
top30_matrix <- as(Groceries[, top30_names], "matrix")

png("output/plots/plot4_item_frequency_heatmap.png", width = 1000, height = 800, res = 100)
image(t(top30_matrix[1:100, ]),  # Show first 100 transactions for readability
      main = "Item Presence Heatmap\n(Top 30 Items, First 100 Transactions)",
      xlab = "Transaction Number",
      ylab = "Items",
      col = c("white", "steelblue"),
      axes = FALSE)
axis(1, at = seq(0, 1, length.out = 100), labels = 1:100)
axis(2, at = seq(0, 1, length.out = 30), labels = rev(top30_names), las = 2)
box()
dev.off()

# Visualization 5 — Cumulative Frequency Distribution
cat("Generating Plot 5: Cumulative Frequency Distribution...\n")

# Calculate cumulative frequency
item_freqs <- sort(itemFrequency(Groceries, type = "relative"), decreasing = TRUE)
cumulative_freq <- cumsum(item_freqs)

png("output/plots/plot5_cumulative_frequency.png", width = 800, height = 600, res = 100)
plot(cumulative_freq[1:50],  # Show top 50 items
     type = "b",
     main = "Cumulative Frequency Distribution\n(Top 50 Items)",
     xlab = "Item Rank",
     ylab = "Cumulative Relative Frequency",
     col = "darkgreen",
     pch = 16,
     cex = 0.8)
abline(h = 0.8, col = "red", lty = 2, lwd = 2)
text(25, 0.82, "80% of transactions", col = "red", cex = 0.8)
grid()
dev.off()

# Store visualization summary
viz_summary <- list(
  total_plots = 5,
  plot_files = c(
    "output/plots/plot1_top20_items_relative.png",
    "output/plots/plot2_items_support_10percent.png", 
    "output/plots/plot3_basket_size_distribution.png",
    "output/plots/plot4_item_frequency_heatmap.png",
    "output/plots/plot5_cumulative_frequency.png"
  ),
  top_items_20 = names(top_items <- sort(itemFrequency(Groceries, type = "relative"), decreasing = TRUE)[1:20]),
  items_above_10_percent = names(itemFrequency(Groceries, type = "relative") > 0.10)
)

assign("visualization_summary", viz_summary, envir = .GlobalEnv)

cat("\n--- Visualization Summary ---\n")
cat("Total plots generated:", viz_summary$total_plots, "\n")
cat("Plots saved in: output/plots/\n")
cat("Top 20 items identified for analysis\n")
cat("Items with >=10% support identified\n")

cat("All Phase 3 visualizations complete.\n")
cat("\n=== PHASE 3 COMPLETE ===\n")
cat("Visualization summary stored in global environment.\n\n")
