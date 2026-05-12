# =============================================================================
# MARKET BASKET ANALYSIS - MAIN SCRIPT
# =============================================================================
# PROJECT   : Market Basket Analysis using R Programming
# TOPIC     : Association Rule Mining with Apriori Algorithm
# DATASET   : Groceries (built-in via 'arules' package)
# LIBRARIES : arules, arulesViz
# AUTHORS   : [Your Team Names]
# DATE      : 2024-2025
# =============================================================================

# -----------------------------------------------------------------------------
# SCRIPT OVERVIEW
# -----------------------------------------------------------------------------
# This is the main orchestration script that runs all phases of the Market Basket
# Analysis project. It executes each phase in sequence and provides a complete
# end-to-end analysis pipeline.
#
# PHASES:
# 1. Data Discovery & Understanding
# 2. Data Preparation
# 3. Data Visualization
# 4. Apriori Algorithm Implementation
# 5. Association Rules Visualization
# 6. Business Insights & Recommendations
# -----------------------------------------------------------------------------

# -----------------------------------------------------------------------------
# SETUP: Install and Load Required Libraries
# -----------------------------------------------------------------------------

# Check if required packages are installed, install if needed
required_packages <- c("arules", "arulesViz")
missing_packages <- required_packages[!required_packages %in% installed.packages()[,"Package"]]

if (length(missing_packages) > 0) {
  cat("Installing missing packages:", paste(missing_packages, collapse = ", "), "\n")
  install.packages(missing_packages, dependencies = TRUE)
}

# Load libraries
suppressPackageStartupMessages({
  library(arules)
  library(arulesViz)
})

cat("=========================================\n")
cat(" Market Basket Analysis using R\n")
cat(" Complete Analysis Pipeline\n")
cat("=========================================\n\n")

# -----------------------------------------------------------------------------
# EXECUTION CONFIGURATION
# -----------------------------------------------------------------------------

# Set execution options
options(stringsAsFactors = FALSE)
options(width = 120)

# Create output directories
create_directories <- function() {
  dirs <- c("output/plots", "output/results")
  for (dir in dirs) {
    if (!dir.exists(dir)) {
      dir.create(dir, recursive = TRUE)
      cat("Created directory:", dir, "\n")
    }
  }
}

# -----------------------------------------------------------------------------
# PHASE EXECUTION FUNCTIONS
# -----------------------------------------------------------------------------

run_phase1 <- function() {
  cat("\n" %+% strrep("=", 60) %+% "\n")
  cat("EXECUTING PHASE 1: DATA DISCOVERY & UNDERSTANDING\n")
  cat(strrep("=", 60) %+% "\n")
  
  if (file.exists("phases/phase1_data_discovery.R")) {
    source("phases/phase1_data_discovery.R")
    cat("✓ Phase 1 completed successfully\n")
    return(TRUE)
  } else {
    cat("✗ Phase 1 script not found\n")
    return(FALSE)
  }
}

run_phase2 <- function() {
  cat("\n" %+% strrep("=", 60) %+% "\n")
  cat("EXECUTING PHASE 2: DATA PREPARATION\n")
  cat(strrep("=", 60) %+% "\n")
  
  if (file.exists("phases/phase2_data_preparation.R")) {
    source("phases/phase2_data_preparation.R")
    cat("✓ Phase 2 completed successfully\n")
    return(TRUE)
  } else {
    cat("✗ Phase 2 script not found\n")
    return(FALSE)
  }
}

run_phase3 <- function() {
  cat("\n" %+% strrep("=", 60) %+% "\n")
  cat("EXECUTING PHASE 3: DATA VISUALIZATION\n")
  cat(strrep("=", 60) %+% "\n")
  
  if (file.exists("phases/phase3_data_visualization.R")) {
    source("phases/phase3_data_visualization.R")
    cat("✓ Phase 3 completed successfully\n")
    return(TRUE)
  } else {
    cat("✗ Phase 3 script not found\n")
    return(FALSE)
  }
}

run_phase4 <- function() {
  cat("\n" %+% strrep("=", 60) %+% "\n")
  cat("EXECUTING PHASE 4: APRIORI ALGORITHM\n")
  cat(strrep("=", 60) %+% "\n")
  
  if (file.exists("phases/phase4_apriori.R")) {
    source("phases/phase4_apriori.R")
    cat("✓ Phase 4 completed successfully\n")
    return(TRUE)
  } else {
    cat("✗ Phase 4 script not found\n")
    return(FALSE)
  }
}

run_phase5 <- function() {
  cat("\n" %+% strrep("=", 60) %+% "\n")
  cat("EXECUTING PHASE 5: ASSOCIATION RULES VISUALIZATION\n")
  cat(strrep("=", 60) %+% "\n")
  
  if (file.exists("phases/phase5_rule_visualization.R")) {
    source("phases/phase5_rule_visualization.R")
    cat("✓ Phase 5 completed successfully\n")
    return(TRUE)
  } else {
    cat("✗ Phase 5 script not found\n")
    return(FALSE)
  }
}

run_phase6 <- function() {
  cat("\n" %+% strrep("=", 60) %+% "\n")
  cat("EXECUTING PHASE 6: BUSINESS INSIGHTS\n")
  cat(strrep("=", 60) %+% "\n")
  
  if (file.exists("phases/phase6_business_insights.R")) {
    source("phases/phase6_business_insights.R")
    cat("✓ Phase 6 completed successfully\n")
    return(TRUE)
  } else {
    cat("✗ Phase 6 script not found\n")
    return(FALSE)
  }
}

# Fix string concatenation for older R versions
`%+%` <- function(x, y) paste0(x, y)

# -----------------------------------------------------------------------------
# MAIN EXECUTION
# -----------------------------------------------------------------------------

# Create necessary directories
cat("Creating output directories...\n")
create_directories()

# Initialize execution tracking
execution_start_time <- Sys.time()
phase_results <- c()

# Execute all phases
cat("Starting complete Market Basket Analysis pipeline...\n")
cat("Execution started at:", format(execution_start_time), "\n")

# Run Phase 1
phase_results[1] <- run_phase1()
if (!phase_results[1]) {
  stop("Phase 1 failed. Stopping execution.")
}

# Run Phase 2
phase_results[2] <- run_phase2()
if (!phase_results[2]) {
  stop("Phase 2 failed. Stopping execution.")
}

# Run Phase 3
phase_results[3] <- run_phase3()
if (!phase_results[3]) {
  stop("Phase 3 failed. Stopping execution.")
}

# Run Phase 4
phase_results[4] <- run_phase4()
if (!phase_results[4]) {
  stop("Phase 4 failed. Stopping execution.")
}

# Run Phase 5
phase_results[5] <- run_phase5()
if (!phase_results[5]) {
  stop("Phase 5 failed. Stopping execution.")
}

# Run Phase 6
phase_results[6] <- run_phase6()
if (!phase_results[6]) {
  stop("Phase 6 failed. Stopping execution.")
}

# -----------------------------------------------------------------------------
# FINAL SUMMARY
# -----------------------------------------------------------------------------

execution_end_time <- Sys.time()
execution_duration <- execution_end_time - execution_start_time

cat("\n" %+% strrep("=", 80) %+% "\n")
cat(" MARKET BASKET ANALYSIS - EXECUTION COMPLETE\n")
cat(strrep("=", 80) %+% "\n")

cat("EXECUTION SUMMARY:\n")
cat("- Start Time:", format(execution_start_time), "\n")
cat("- End Time:", format(execution_end_time), "\n")
cat("- Total Duration:", round(execution_duration, 2), attr(execution_duration, "units"), "\n")
cat("- Phases Completed:", sum(phase_results), "/ 6\n\n")

cat("PHASE STATUS:\n")
phase_names <- c("Data Discovery", "Data Preparation", "Data Visualization", 
                 "Apriori Algorithm", "Rules Visualization", "Business Insights")
for (i in 1:6) {
  status <- if (phase_results[i]) "✓ SUCCESS" else "✗ FAILED"
  cat("- Phase", i, "(", phase_names[i], "):", status, "\n")
}

cat("\nOUTPUT FILES GENERATED:\n")

# List plot files
if (dir.exists("output/plots")) {
  plot_files <- list.files("output/plots", pattern = "\\.png$", full.names = FALSE)
  cat("Plots generated (" %+% length(plot_files) %+% " files):\n")
  for (file in plot_files) {
    cat("  - output/plots/" %+% file %+% "\n")
  }
}

# List result files
if (dir.exists("output/results")) {
  result_files <- list.files("output/results", full.names = FALSE)
  cat("Results generated (" %+% length(result_files) %+% " files):\n")
  for (file in result_files) {
    cat("  - output/results/" %+% file %+% "\n")
  }
}

cat("\nKEY RESULTS SUMMARY:\n")
if (exists("dataset_info")) {
  cat("- Dataset:", dataset_info$transactions, "transactions,", dataset_info$items, "items\n")
}
if (exists("apriori_results")) {
  cat("- Association Rules Generated:", apriori_results$total_rules, "\n")
  cat("- Rules After Pruning:", apriori_results$pruned_rules, "\n")
}
if (exists("business_insights")) {
  cat("- Business Insights Generated: ✓\n")
  cat("- Executive Summary: output/results/executive_summary.txt\n")
}

cat("\nNEXT STEPS:\n")
cat("1. Review the executive summary: output/results/executive_summary.txt\n")
cat("2. Examine visualizations in: output/plots/\n")
cat("3. Analyze detailed results in: output/results/\n")
cat("4. Implement business recommendations based on insights\n")

cat("\n" %+% strrep("=", 80) %+% "\n")
cat(" Analysis Complete! Thank you for using Market Basket Analysis.\n")
cat(strrep("=", 80) %+% "\n")

# -----------------------------------------------------------------------------
# CLEANUP (Optional)
# -----------------------------------------------------------------------------

# Uncomment the following lines to clean up workspace after execution
# rm(list = ls())
# gc()

cat("Script execution completed successfully!\n")
