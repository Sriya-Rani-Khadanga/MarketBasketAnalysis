# =============================================================================
# PHASE 5: VISUALIZATION OF ASSOCIATION RULES
# =============================================================================
# PROJECT   : Market Basket Analysis using R Programming
# TOPIC     : Association Rule Mining with Apriori Algorithm
# DATASET   : Groceries (built-in via 'arules' package)
# LIBRARIES : arules, arulesViz
# =============================================================================

cat("\n\n--- PHASE 5: RULE VISUALIZATIONS ---\n")

# Load required libraries
suppressPackageStartupMessages({
  library(arules)
  library(arulesViz)
})

# Ensure results from Phase 4 are available
if (!exists("rules_final")) {
  cat("Error: Phase 4 results not found. Please run phase4_apriori.R first.\n")
  stop("Missing required data from Phase 4")
}

# Create output directory if it doesn't exist
if (!dir.exists("output/plots")) {
  dir.create("output/plots", recursive = TRUE)
}

# Use the final pruned rules for all visualizations
# Take top 50 by lift to keep visualizations clean and readable
top50 <- head(sort(rules_final, by = "lift"), 50)
top20 <- head(top50, 20)
top10 <- head(top20, 10)

# Visualization 4 — Scatter Plot (Support vs Confidence, shaded by Lift)
cat("Generating Plot 6: Scatter Plot of Rules...\n")

png("output/plots/plot6_rules_scatterplot.png", width = 800, height = 600, res = 100)
plot(
  rules_final,
  method  = "scatterplot",
  measure = c("support", "confidence"),
  shading = "lift",
  main    = "Association Rules: Support vs Confidence\n(Color = Lift value)"
)
dev.off()

# Interpretation:
# - X-axis = Support (how common the rule is)
# - Y-axis = Confidence (how reliable the rule is)
# - Color = Lift (darker = higher lift = stronger association)
# - Best rules: High confidence + High lift (top-right, dark colored)
# - High support rules tend to involve common items like whole milk

# Visualization 5 — Network Graph of Top 20 Rules
cat("Generating Plot 7: Network Graph of Top 20 Rules...\n")

png("output/plots/plot7_network_graph_top20.png", width = 1000, height = 800, res = 100)
plot(
  top20,
  method  = "graph",
  control = list(type = "items"),
  main    = "Network Graph: Top 20 Rules by Lift"
)
dev.off()

# Interpretation:
# - Circles (nodes) = individual grocery items
# - Arrows = association rules (LHS → RHS)
# - Circle size ∝ Support of the item
# - Arrow color ∝ Lift of the rule
# - Clusters of connected items = frequently co-purchased product groups
# - Look for "hub" items that connect many rules (e.g., whole milk, yogurt)

# Visualization 6 — Matrix Visualization
cat("Generating Plot 8: Matrix Plot of Top 50 Rules...\n")

png("output/plots/plot8_matrix_plot_top50.png", width = 1000, height = 800, res = 100)
plot(
  top50,
  method  = "matrix",
  measure = "lift",
  main    = "Matrix Plot: LHS vs RHS colored by Lift"
)
dev.off()

# Interpretation:
# - Rows = LHS items (antecedents)
# - Columns = RHS items (consequents)
# - Colored cells = rules exist between those items
# - Darker/warmer colors = higher lift = stronger association
# - White cells = no rule between those items

# Visualization 7 — Grouped Matrix Plot
cat("Generating Plot 9: Grouped Matrix Plot...\n")

png("output/plots/plot9_grouped_matrix.png", width = 1000, height = 800, res = 100)
plot(
  top50,
  method = "grouped",
  main   = "Grouped Rules Matrix"
)
dev.off()

# Interpretation:
# - Balloons at intersections represent rules
# - Balloon SIZE ∝ Support (bigger = more common)
# - Balloon COLOR ∝ Lift (darker = stronger)
# - Groups of LHS items on left, RHS items on top

# Visualization 8 — Parallel Coordinates Plot (for complex rules)
cat("Generating Plot 10: Parallel Coordinates Plot...\n")

png("output/plots/plot10_parallel_coordinates.png", width = 1000, height = 800, res = 100)
plot(
  top20,
  method  = "paracoord",
  control = list(reorder = TRUE),
  main    = "Parallel Coordinates Plot of Top 20 Rules"
)
dev.off()

# Interpretation:
# - Each vertical axis = one item position in the rule
# - Lines connecting items = rules
# - Width of line ∝ Support
# - Color ∝ Lift
# - Good for visualizing multi-item rules (3, 4, 5 items)

# Visualization 9 — Double Decker Plot (for specific consequents)
cat("Generating Plot 11: Double Decker Plot for 'whole milk'...\n")

# Get rules where whole milk is the consequent
milk_consequent_rules <- subset(rules_final, rhs %in% "whole milk")
milk_top10 <- head(sort(milk_consequent_rules, by = "lift"), 10)

if (length(milk_top10) > 0) {
  png("output/plots/plot11_double_decker_milk.png", width = 1000, height = 600, res = 100)
  plot(
    milk_top10,
    method = "doubledecker",
    main = "Double Decker Plot: Rules Leading to Whole Milk"
  )
  dev.off()
} else {
  cat("No rules found with 'whole milk' as consequent\n")
}

# Visualization 10 — 3D Scatter Plot
cat("Generating Plot 12: 3D Scatter Plot...\n")

png("output/plots/plot12_3d_scatterplot.png", width = 800, height = 600, res = 100)
plot(
  top50,
  method = "scatterplot3d",
  measure = c("support", "confidence", "lift"),
  main = "3D Scatter Plot: Support, Confidence, and Lift"
)
dev.off()

# Visualization 11 — Rule Explorer (Interactive-style summary)
cat("Generating Plot 13: Rule Explorer Summary...\n")

png("output/plots/plot13_rule_explorer.png", width = 1200, height = 800, res = 100)
plot(
  top20,
  method = "scatterplot",
  measure = c("support", "confidence"),
  shading = "lift",
  main = "Rule Explorer: Top 20 Rules\n(Interactive-style Summary)",
  control = list(jitter = 2)
)
dev.off()

# Create visualization summary
rule_viz_summary <- list(
  total_plots = 8,
  plot_files = c(
    "output/plots/plot6_rules_scatterplot.png",
    "output/plots/plot7_network_graph_top20.png",
    "output/plots/plot8_matrix_plot_top50.png",
    "output/plots/plot9_grouped_matrix.png",
    "output/plots/plot10_parallel_coordinates.png",
    "output/plots/plot11_double_decker_milk.png",
    "output/plots/plot12_3d_scatterplot.png",
    "output/plots/plot13_rule_explorer.png"
  ),
  top_rules_visualized = c(
    top10_count = length(top10),
    top20_count = length(top20),
    top50_count = length(top50)
  ),
  visualization_types = c(
    "Scatter Plot",
    "Network Graph", 
    "Matrix Plot",
    "Grouped Matrix",
    "Parallel Coordinates",
    "Double Decker",
    "3D Scatter Plot",
    "Rule Explorer"
  )
)

# Store visualization summary
assign("rule_visualization_summary", rule_viz_summary, envir = .GlobalEnv)

# Generate a summary report of key insights from visualizations
cat("\n--- Visualization Insights Summary ---\n")
cat("1. Network Graph shows key hub items and product clusters\n")
cat("2. Scatter Plot identifies high-quality rules (high confidence + lift)\n")
cat("3. Matrix Plot reveals item-to-item association patterns\n")
cat("4. Parallel Coordinates shows complex multi-item rule structures\n")
cat("5. Double Decker Plot highlights antecedent patterns for specific consequents\n")

cat("\n--- Visualization Summary ---\n")
cat("Total rule visualization plots generated:", rule_viz_summary$total_plots, "\n")
cat("Rules visualized: Top", rule_viz_summary$top_rules_visualized["top10_count"], 
    ",", rule_viz_summary$top_rules_visualized["top20_count"], 
    ",", rule_viz_summary$top_rules_visualized["top50_count"], "\n")
cat("All plots saved in: output/plots/\n")

cat("\nAll visualizations generated successfully!\n")
cat("\n=== PHASE 5 COMPLETE ===\n")
cat("Rule visualization summary stored in global environment.\n\n")
