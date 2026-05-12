# =============================================================================
# PHASE 4: IMPLEMENTATION — APRIORI ALGORITHM
# =============================================================================
# PROJECT   : Market Basket Analysis using R Programming
# TOPIC     : Association Rule Mining with Apriori Algorithm
# DATASET   : Groceries (built-in via 'arules' package)
# LIBRARIES : arules, arulesViz
# =============================================================================

cat("\n\n--- PHASE 4: IMPLEMENTATION ---\n")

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
if (!dir.exists("output/results")) {
  dir.create("output/results", recursive = TRUE)
}

# -----------------------------------------------------------------------------
# CONCEPT: Support, Confidence, and Lift
# -----------------------------------------------------------------------------
# Before running Apriori, understand the three key metrics:
#
# SUPPORT(A => B)    = P(A ∩ B) = transactions with both A and B / total transactions
#                   → Measures how FREQUENTLY the rule occurs
#                   → Low support = rare combination
#
# CONFIDENCE(A => B) = P(B|A) = Support(A ∩ B) / Support(A)
#                   → Measures how RELIABLE the rule is
#                   → "When A is bought, how often is B also bought?"
#
# LIFT(A => B)       = Confidence(A => B) / Support(B)
#                   → Measures how much BETTER the rule is than random chance
#                   → Lift > 1: positive association (items bought together more than expected)
#                   → Lift = 1: independence (no relationship)
#                   → Lift < 1: negative association (items avoid each other)

cat("\n--- Key Metrics Explained ---\n")
cat("SUPPORT: How frequently the rule occurs in the dataset\n")
cat("CONFIDENCE: How reliable the rule is when antecedent is present\n")
cat("LIFT: How much better than random chance the rule performs\n\n")

# -----------------------------------------------------------------------------
# Step 4.1 — Run Apriori Algorithm
# -----------------------------------------------------------------------------

cat("Running Apriori algorithm...\n")

# Set parameters for Apriori
apriori_params <- list(
  supp    = 0.001,   # Min support: at least 0.1% of 9835 ≈ 10 transactions
  conf    = 0.80,    # Min confidence: rule must be correct 80% of the time
  minlen  = 2,       # Minimum rule length: at least 1 item on LHS + 1 on RHS
  maxlen  = 5        # Maximum rule length: up to 4 items on LHS + 1 on RHS
)

rules <- apriori(
  Groceries,
  parameter = apriori_params
)

cat("Apriori complete!\n")
cat("Total rules generated:", length(rules), "\n")

# Summary of all rules
cat("\n--- Summary of Generated Rules ---\n")
rules_summary <- summary(rules)
print(rules_summary)

# Key things to note in summary output:
# - Rule length distribution (how complex the rules are)
# - Quality measures: min/max/mean of support, confidence, lift
# - Maximum lift achieved (higher is more interesting)

# -----------------------------------------------------------------------------
# Step 4.2 — View Top Rules (Sorted by Lift)
# -----------------------------------------------------------------------------
# Lift is the BEST metric to sort by because it balances both
# frequency and strength of association.

cat("\n--- Top 15 Rules Sorted by LIFT ---\n")
rules_by_lift <- sort(rules, by = "lift", decreasing = TRUE)
top15_lift <- head(rules_by_lift, 15)
inspect(top15_lift)

# Expected Top Rules (examples):
# {Instant food products, soda}    => {hamburger meat}  lift: ~18.99
# {soda, popcorn}                  => {salty snack}     lift: ~16.70
# {ham, processed cheese}          => {white bread}     lift: ~15.05
# {liquor, red/blush wine}         => {bottled beer}    lift: ~11.24

# -----------------------------------------------------------------------------
# Step 4.3 — View Top Rules Sorted by Confidence
# -----------------------------------------------------------------------------
cat("\n--- Top 10 Rules Sorted by CONFIDENCE ---\n")
rules_by_conf <- sort(rules, by = "confidence", decreasing = TRUE)
top10_conf <- head(rules_by_conf, 10)
inspect(top10_conf)

# High confidence = very reliable rule
# Example: {liquor, wine} => {beer} with confidence 0.90 means:
# 90% of customers who buy liquor + wine ALSO buy beer

# -----------------------------------------------------------------------------
# Step 4.4 — View Top Rules Sorted by Support
# -----------------------------------------------------------------------------
cat("\n--- Top 10 Rules Sorted by SUPPORT ---\n")
rules_by_supp <- sort(rules, by = "support", decreasing = TRUE)
top10_supp <- head(rules_by_supp, 10)
inspect(top10_supp)

# High support = frequently occurring pattern
# These are the most COMMON associations, even if not the strongest

# -----------------------------------------------------------------------------
# Step 4.5 — Filter Rules for Specific Items
# -----------------------------------------------------------------------------

# === WHOLE MILK: What leads to buying whole milk? (RHS = whole milk) ===
cat("\n--- Rules WHERE 'whole milk' is the OUTCOME (RHS) ---\n")
milk_rhs <- subset(rules, rhs %in% "whole milk")
milk_rhs_sorted <- sort(milk_rhs, by = "confidence", decreasing = TRUE)
milk_rhs_top8 <- head(milk_rhs_sorted, 8)
inspect(milk_rhs_top8)
# Business Use: If a customer has these LHS items in cart → recommend whole milk

# === WHOLE MILK: What do milk buyers also buy? (LHS = whole milk) ===
cat("\n--- Rules WHERE 'whole milk' is the TRIGGER (LHS) ---\n")
milk_lhs <- subset(rules, lhs %in% "whole milk")
milk_lhs_sorted <- sort(milk_lhs, by = "lift", decreasing = TRUE)
milk_lhs_top8 <- head(milk_lhs_sorted, 8)
inspect(milk_lhs_top8)
# Business Use: When whole milk is in cart → recommend these items

# === YOGURT rules ===
cat("\n--- Rules INVOLVING 'yogurt' (either side) ---\n")
yogurt_rules <- subset(rules, items %in% "yogurt")
yogurt_rules_sorted <- sort(yogurt_rules, by = "lift", decreasing = TRUE)
yogurt_top6 <- head(yogurt_rules_sorted, 6)
inspect(yogurt_top6)

# === ALCOHOL rules ===
cat("\n--- Rules INVOLVING alcohol (beer, wine, liquor) ---\n")
alcohol_rules <- subset(rules, items %in% c("bottled beer", "red/blush wine", "liquor"))
alcohol_rules_sorted <- sort(alcohol_rules, by = "lift", decreasing = TRUE)
alcohol_top6 <- head(alcohol_rules_sorted, 6)
inspect(alcohol_top6)

# -----------------------------------------------------------------------------
# Step 4.6 — Remove Redundant Rules
# -----------------------------------------------------------------------------
# A rule is redundant if a simpler, more general rule with the same or
# higher confidence already exists.

cat("\n--- Removing Redundant Rules ---\n")
redundant <- is.redundant(rules)
cat("Redundant rules found:", sum(redundant), "\n")

rules_pruned <- rules[!redundant]
cat("Rules after pruning:", length(rules_pruned), "\n")

# Work with pruned rules from here on
rules_final <- sort(rules_pruned, by = "lift", decreasing = TRUE)

cat("\n--- Final Top 10 Rules (Pruned, Sorted by Lift) ---\n")
final_top10 <- head(rules_final, 10)
inspect(final_top10)

# -----------------------------------------------------------------------------
# Step 4.7 — Parameter Sensitivity Analysis
# -----------------------------------------------------------------------------
# How does changing support/confidence thresholds affect the number of rules?

cat("\n--- Parameter Sensitivity Analysis ---\n")

params <- list(
  list(s = 0.010, c = 0.50, label = "Strict   (supp=1.0%, conf=50%)"),
  list(s = 0.005, c = 0.40, label = "Moderate (supp=0.5%, conf=40%)"),
  list(s = 0.001, c = 0.80, label = "Strong   (supp=0.1%, conf=80%)"),
  list(s = 0.001, c = 0.10, label = "Relaxed  (supp=0.1%, conf=10%)")
)

sensitivity_results <- data.frame(
  Parameter_Set = character(),
  Support = numeric(),
  Confidence = numeric(),
  Rules_Generated = integer(),
  stringsAsFactors = FALSE
)

for (i in seq_along(params)) {
  p <- params[[i]]
  r_temp <- apriori(Groceries,
                    parameter = list(supp = p$s, conf = p$c, minlen = 2),
                    control   = list(verbose = FALSE))
  
  cat(sprintf("  %s  =>  %d rules\n", p$label, length(r_temp)))
  
  sensitivity_results[i, ] <- list(p$label, p$s, p$c, length(r_temp))
}

# -----------------------------------------------------------------------------
# Step 4.8 — Save Results
# -----------------------------------------------------------------------------

# Save key results to files
write(top15_lift, file = "output/results/top15_rules_by_lift.txt", sep = "\t")
write(top10_conf, file = "output/results/top10_rules_by_confidence.txt", sep = "\t")
write(top10_supp, file = "output/results/top10_rules_by_support.txt", sep = "\t")
write(final_top10, file = "output/results/final_top10_rules.txt", sep = "\t")

# Save sensitivity analysis
write.csv(sensitivity_results, "output/results/parameter_sensitivity.csv", row.names = FALSE)

# Create comprehensive results object
apriori_results <- list(
  parameters = apriori_params,
  total_rules = length(rules),
  pruned_rules = length(rules_pruned),
  top_rules_lift = top15_lift,
  top_rules_confidence = top10_conf,
  top_rules_support = top10_supp,
  final_rules = final_top10,
  milk_rhs_rules = milk_rhs_top8,
  milk_lhs_rules = milk_lhs_top8,
  yogurt_rules = yogurt_top6,
  alcohol_rules = alcohol_top6,
  sensitivity_analysis = sensitivity_results,
  rules_summary = rules_summary
)

# Store results for later phases
assign("apriori_results", apriori_results, envir = .GlobalEnv)
assign("rules_final", rules_final, envir = .GlobalEnv)

cat("\n--- Results Summary ---\n")
cat("Total rules generated:", apriori_results$total_rules, "\n")
cat("Rules after pruning:", apriori_results$pruned_rules, "\n")
cat("Results saved to output/results/\n")

cat("\n=== PHASE 4 COMPLETE ===\n")
cat("Apriori analysis complete. Results stored in global environment.\n\n")
