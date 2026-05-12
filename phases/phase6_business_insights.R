# =============================================================================
# PHASE 6: RESULTS & BUSINESS INSIGHTS
# =============================================================================
# PROJECT   : Market Basket Analysis using R Programming
# TOPIC     : Association Rule Mining with Apriori Algorithm
# DATASET   : Groceries (built-in via 'arules' package)
# LIBRARIES : arules, arulesViz
# =============================================================================

cat("\n\n=== FINAL RESULTS & BUSINESS INSIGHTS ===\n\n")

# Load required libraries
suppressPackageStartupMessages({
  library(arules)
  library(arulesViz)
})

# Ensure results from previous phases are available
if (!exists("apriori_results") || !exists("dataset_info")) {
  cat("Error: Previous phase results not found. Please run earlier phases first.\n")
  stop("Missing required data from previous phases")
}

# Create output directory if it doesn't exist
if (!dir.exists("output/results")) {
  dir.create("output/results", recursive = TRUE)
}

cat("--- PROJECT SUMMARY ---\n")
cat("Dataset         : Groceries\n")
cat("Total Transactions: 9,835\n")
cat("Total Items     : 169\n")
cat("Rules Generated : ", apriori_results$total_rules, "\n")
cat("After Pruning   : ", apriori_results$pruned_rules, "\n")
cat("Min Support Used: 0.001 (0.1%)\n")
cat("Min Confidence  : 0.80 (80%)\n\n")

cat("--- TOP 5 RULES BY LIFT (FINAL) ---\n")
inspect(head(apriori_results$final_rules, 5))

# -----------------------------------------------------------------------------
# BUSINESS INSIGHTS GENERATION
# -----------------------------------------------------------------------------

cat("\n--- BUSINESS INSIGHTS ---\n")

# Extract key business insights from the rules
final_rules <- apriori_results$final_rules

# Insight 1: Dairy Cluster Analysis
dairy_items <- c("whole milk", "yogurt", "curd", "butter", "cream cheese")
dairy_rules <- subset(final_rules, items %in% dairy_items)

if (length(dairy_rules) > 0) {
  cat("1. DAIRY CLUSTER: Milk, yogurt, curd, butter are tightly associated.\n")
  cat("   → Create a 'Dairy Essentials' bundle or place them in adjacent aisles.\n\n")
  
  # Save dairy-specific rules
  write(dairy_rules, file = "output/results/dairy_cluster_rules.txt", sep = "\t")
}

# Insight 2: Alcohol Pattern Analysis
alcohol_items <- c("bottled beer", "red/blush wine", "liquor", "white wine")
alcohol_rules <- subset(final_rules, items %in% alcohol_items)

if (length(alcohol_rules) > 0) {
  top_alcohol <- head(sort(alcohol_rules, by = "confidence", decreasing = TRUE), 3)
  cat("2. ALCOHOL PATTERN: High confidence alcohol associations found.\n")
  inspect(top_alcohol)
  cat("   → Show complementary alcohol recommendations when items added to cart.\n\n")
  
  # Save alcohol-specific rules
  write(alcohol_rules, file = "output/results/alcohol_pattern_rules.txt", sep = "\t")
}

# Insight 3: Snack + Beverage Pattern
snack_items <- c("soda", "popcorn", "salty snack", "potato chips")
snack_beverage_rules <- subset(final_rules, items %in% snack_items)

if (length(snack_beverage_rules) > 0) {
  cat("3. SNACK + BEVERAGE: Strong associations between snacks and drinks.\n")
  inspect(head(sort(snack_beverage_rules, by = "lift", decreasing = TRUE), 3))
  cat("   → Bundle snacks+drinks for party/movie-night promotions.\n\n")
  
  # Save snack-beverage rules
  write(snack_beverage_rules, file = "output/results/snack_beverage_rules.txt", sep = "\t")
}

# Insight 4: Sandwich/Baking Patterns
sandwich_items <- c("ham", "cheese", "white bread", "butter")
sandwich_rules <- subset(final_rules, items %in% sandwich_items)

if (length(sandwich_rules) > 0) {
  cat("4. SANDWICH FIXINGS: Strong associations for sandwich ingredients.\n")
  inspect(head(sort(sandwich_rules, by = "lift", decreasing = TRUE), 3))
  cat("   → Offer a pre-packaged 'Sandwich Kit' or combo deal.\n\n")
  
  # Save sandwich rules
  write(sandwich_rules, file = "output/results/sandwich_rules.txt", sep = "\t")
}

# Insight 5: Baking Cluster
baking_items <- c("sugar", "baking powder", "flour", "eggs")
baking_rules <- subset(final_rules, items %in% baking_items)

if (length(baking_rules) > 0) {
  cat("5. BAKING CLUSTER: Strong baking ingredient associations.\n")
  inspect(head(sort(baking_rules, by = "lift", decreasing = TRUE), 3))
  cat("   → Create a 'Baking Essentials Box' product bundle.\n\n")
  
  # Save baking rules
  write(baking_rules, file = "output/results/baking_cluster_rules.txt", sep = "\t")
}

# -----------------------------------------------------------------------------
# RECOMMENDATION SYSTEM INSIGHTS
# -----------------------------------------------------------------------------

cat("--- RECOMMENDATION SYSTEM INSIGHTS ---\n")

# High-confidence rules for recommendation engine
high_conf_rules <- subset(final_rules, confidence > 0.90)
cat("High-confidence rules (>90%) for recommendations:", length(high_conf_rules), "\n")

if (length(high_conf_rules) > 0) {
  cat("Top high-confidence recommendations:\n")
  inspect(head(sort(high_conf_rules, by = "lift", decreasing = TRUE), 5))
  cat("\n")
  
  # Save high-confidence rules
  write(high_conf_rules, file = "output/results/high_confidence_recommendations.txt", sep = "\t")
}

# High-lift rules for cross-selling opportunities
high_lift_rules <- subset(final_rules, lift > 5.0)
cat("High-lift rules (>5.0) for cross-selling:", length(high_lift_rules), "\n")

if (length(high_lift_rules) > 0) {
  cat("Top cross-selling opportunities:\n")
  inspect(head(sort(high_lift_rules, by = "lift", decreasing = TRUE), 5))
  cat("\n")
  
  # Save high-lift rules
  write(high_lift_rules, file = "output/results/high_lift_cross_selling.txt", sep = "\t")
}

# -----------------------------------------------------------------------------
# INVENTORY MANAGEMENT INSIGHTS
# -----------------------------------------------------------------------------

cat("--- INVENTORY MANAGEMENT INSIGHTS ---\n")

# Items that frequently appear together should be stocked together
frequent_pairs <- subset(final_rules, size(lhs) == 1 & size(rhs) == 1 & support > 0.005)
cat("Frequently co-purchased item pairs (support > 0.5%):\n")
inspect(head(sort(frequent_pairs, by = "support", decreasing = TRUE), 10))

# Save inventory insights
write(frequent_pairs, file = "output/results/inventory_co_purchasing.txt", sep = "\t")

# -----------------------------------------------------------------------------
# PROMOTIONAL STRATEGY INSIGHTS
# -----------------------------------------------------------------------------

cat("\n--- PROMOTIONAL STRATEGY INSIGHTS ---\n")

# Identify potential bundle opportunities
bundle_candidates <- subset(final_rules, 
                          confidence > 0.85 & lift > 3.0 & size(lhs) <= 2)

cat("Bundle promotion candidates (high confidence & lift):\n")
inspect(head(sort(bundle_candidates, by = "confidence", decreasing = TRUE), 8))

# Save bundle recommendations
write(bundle_candidates, file = "output/results/bundle_promotions.txt", sep = "\t")

# -----------------------------------------------------------------------------
# COMPREHENSIVE BUSINESS REPORT
# -----------------------------------------------------------------------------

# Create comprehensive business insights report
business_report <- list(
  project_summary = list(
    dataset = "Groceries",
    transactions = dataset_info$transactions,
    items = dataset_info$items,
    total_rules = apriori_results$total_rules,
    pruned_rules = apriori_results$pruned_rules,
    parameters = apriori_results$parameters
  ),
  
  key_insights = list(
    dairy_cluster = if (exists("dairy_rules") && length(dairy_rules) > 0) length(dairy_rules) else 0,
    alcohol_patterns = if (exists("alcohol_rules") && length(alcohol_rules) > 0) length(alcohol_rules) else 0,
    snack_beverage = if (exists("snack_beverage_rules") && length(snack_beverage_rules) > 0) length(snack_beverage_rules) else 0,
    sandwich_fixings = if (exists("sandwich_rules") && length(sandwich_rules) > 0) length(sandwich_rules) else 0,
    baking_cluster = if (exists("baking_rules") && length(baking_rules) > 0) length(baking_rules) else 0
  ),
  
  recommendations = list(
    high_conf_rules = if (exists("high_conf_rules")) length(high_conf_rules) else 0,
    high_lift_rules = if (exists("high_lift_rules")) length(high_lift_rules) else 0,
    bundle_opportunities = if (exists("bundle_candidates")) length(bundle_candidates) else 0,
    inventory_pairs = if (exists("frequent_pairs")) length(frequent_pairs) else 0
  ),
  
  top_rules = apriori_results$final_rules,
  
  action_items = c(
    "Implement dairy product bundles and strategic placement",
    "Create alcohol recommendation engine for cross-selling",
    "Design snack + beverage combo promotions",
    "Develop sandwich kit product bundles",
    "Launch baking essentials promotional campaigns",
    "Optimize inventory based on co-purchasing patterns",
    "Implement real-time recommendation system using high-confidence rules"
  )
)

# Save comprehensive report
saveRDS(business_report, "output/results/comprehensive_business_insights.rds")

# Create executive summary text file
executive_summary <- c(
  "MARKET BASKET ANALYSIS - EXECUTIVE SUMMARY",
  "==========================================",
  "",
  paste("Dataset:", business_report$project_summary$dataset),
  paste("Transactions Analyzed:", business_report$project_summary$transactions),
  paste("Unique Products:", business_report$project_summary$items),
  paste("Association Rules Generated:", business_report$project_summary$total_rules),
  paste("High-Quality Rules (Pruned):", business_report$project_summary$pruned_rules),
  "",
  "KEY BUSINESS INSIGHTS:",
  paste("- Dairy Product Associations:", business_report$key_insights$dairy_cluster, "rules"),
  paste("- Alcohol Purchase Patterns:", business_report$key_insights$alcohol_patterns, "rules"),
  paste("- Snack & Beverage Pairings:", business_report$key_insights$snack_beverage, "rules"),
  paste("- Sandwich Ingredient Groups:", business_report$key_insights$sandwich_fixings, "rules"),
  paste("- Baking Product Clusters:", business_report$key_insights$baking_cluster, "rules"),
  "",
  "RECOMMENDATION OPPORTUNITIES:",
  paste("- High-Confidence Rules:", business_report$recommendations$high_conf_rules),
  paste("- Cross-Selling Opportunities:", business_report$recommendations$high_lift_rules),
  paste("- Bundle Promotions:", business_report$recommendations$bundle_opportunities),
  paste("- Inventory Optimization Pairs:", business_report$recommendations$inventory_pairs),
  "",
  "RECOMMENDED ACTIONS:",
  paste("1.", business_report$action_items[1]),
  paste("2.", business_report$action_items[2]),
  paste("3.", business_report$action_items[3]),
  paste("4.", business_report$action_items[4]),
  paste("5.", business_report$action_items[5]),
  paste("6.", business_report$action_items[6]),
  paste("7.", business_report$action_items[7]),
  "",
  "All detailed results saved in output/results/ directory",
  "Visualizations available in output/plots/ directory"
)

writeLines(executive_summary, "output/results/executive_summary.txt")

# Store business insights for final summary
assign("business_insights", business_report, envir = .GlobalEnv)

cat("\n--- Business Intelligence Summary ---\n")
cat("Executive summary created: output/results/executive_summary.txt\n")
cat("Comprehensive report saved: output/results/comprehensive_business_insights.rds\n")
cat("Specialized rule sets saved for each business category\n")
cat("Action items identified for implementation\n")

cat("=========================================\n")
cat(" Analysis Complete!\n")
cat("=========================================\n")

cat("\n=== PHASE 6 COMPLETE ===\n")
cat("Business insights generated and stored in global environment.\n\n")
