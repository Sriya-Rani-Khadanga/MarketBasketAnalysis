# Market Basket Analysis using R Programming

## Project Overview
This project implements Association Rule Mining using the Apriori Algorithm on the Groceries dataset. The analysis identifies meaningful patterns in customer purchasing behavior to derive actionable business insights.

## Dataset
- **Dataset**: Groceries (built-in via 'arules' package)
- **Transactions**: 9,835 real-world supermarket transactions
- **Unique Items**: 169 different grocery products
- **Source**: arules package

## Libraries Required
- `arules` - Mining Association Rules
- `arulesViz` - Visualizing Association Rules

## Project Structure
```
marketBasket/
├── README.md                    # This file
├── market_basket_analysis.R    # Main analysis script
├── phases/
│   ├── phase1_data_discovery.R     # Data discovery and understanding
│   ├── phase2_data_preparation.R   # Data preparation and quality checks
│   ├── phase3_data_visualization.R # Initial data visualization
│   ├── phase4_apriori.R           # Apriori algorithm implementation
│   ├── phase5_rule_visualization.R # Association rules visualization
│   └── phase6_business_insights.R  # Results and business insights
├── output/
│   ├── plots/                   # Generated visualizations
│   └── results/                 # Analysis results and reports
└── requirements.txt             # R package dependencies
```

## Key Metrics Explained
- **Support**: P(A ∩ B) - How frequently the rule occurs
- **Confidence**: P(B|A) - How reliable the rule is
- **Lift**: Confidence(A => B) / Support(B) - How much better than random chance

## Business Applications
1. **Product Placement**: Identify which items should be placed together
2. **Cross-selling**: Recommend complementary products
3. **Bundle Creation**: Create attractive product bundles
4. **Inventory Management**: Optimize stock based on purchasing patterns
5. **Promotional Strategies**: Design effective marketing campaigns

## Usage
Run the complete analysis:
```r
source("market_basket_analysis.R")
```

Or run individual phases:
```r
source("phases/phase1_data_discovery.R")
source("phases/phase2_data_preparation.R")
# ... etc
```

## Key Findings
- **Dairy Cluster**: Milk, yogurt, curd, butter show strong associations
- **Alcohol Pattern**: {liquor + wine} => {beer} with 90%+ confidence
- **Snack + Beverage**: {soda + popcorn} => {salty snack}
- **Sandwich Fixings**: {ham + cheese} => {white bread} (Lift: 15)
- **Baking Cluster**: {sugar + baking powder} => {flour}

## Authors
[Your Team Names]

## Date
2024-2025
