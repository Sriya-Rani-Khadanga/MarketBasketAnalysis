"""
=============================================================================
MARKET BASKET ANALYSIS - PYTHON VERSION
=============================================================================
PROJECT   : Market Basket Analysis using Python
TOPIC     : Association Rule Mining with Apriori Algorithm
DATASET   : Groceries Dataset (simulated)
LIBRARIES : pandas, numpy, matplotlib, seaborn, mlxtend, plotly
AUTHORS   : [Your Team Names]
DATE      : 2024-2025
=============================================================================
"""

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
from mlxtend.frequent_patterns import apriori, association_rules
from mlxtend.preprocessing import TransactionEncoder
import plotly.express as px
import plotly.graph_objects as go
from plotly.subplots import make_subplots
import networkx as nx
from itertools import combinations
import warnings
warnings.filterwarnings('ignore')

# Set style for better visualizations
plt.style.use('seaborn-v0_8')
sns.set_palette("husl")

class MarketBasketAnalysis:
    """
    Complete Market Basket Analysis Pipeline in Python
    """
    
    def __init__(self):
        self.data = None
        self.transaction_data = None
        self.frequent_itemsets = None
        self.rules = None
        self.results = {}
        
    def load_groceries_data(self):
        """
        Load and create a simulated Groceries dataset similar to the R version
        """
        print("=" * 60)
        print("LOADING GROCERIES DATASET")
        print("=" * 60)
        
        # Create a simulated dataset based on the original Groceries dataset characteristics
        np.random.seed(42)
        
        # Common grocery items (similar to original dataset)
        items = [
            'whole milk', 'other vegetables', 'rolls/buns', 'soda', 'yogurt',
            'bottled water', 'root vegetables', 'tropical fruit', 'shopping bags',
            'sausage', 'whipped/sour cream', 'pastry', 'citrus fruit', 'bottled beer',
            'newspapers', 'canned beer', 'fruit/vegetable juice', 'hard cheese',
            'detergent', 'paper towels', 'curd', 'brown bread', 'pork', 'butter',
            'domestic eggs', 'margarine', 'frozen vegetables', 'chicken', 'beef',
            'hamburger meat', 'pip fruit', 'specialty chocolate', 'coffee',
            'dessert', 'flour', 'sweet spreads', 'salty snack', 'instant food products',
            'processed cheese', 'red/blush wine', 'liquor', 'white bread',
            'potato products', 'herbs', 'frozen meals', 'kitchen towels',
            'cling film/bags', 'sugar', 'baking powder', 'candy', 'ice cream',
            'frozen potato products', 'jam/marmalade', 'grapes', 'packaged fruit/vegetables',
            'onions', 'meat', 'turkey', 'fish', 'pasta', 'rice', 'oil',
            'vinegar', 'pickled vegetables', 'chocolate', 'cookies', 'cake',
            'specialty vegetables', 'specialty cheese', 'cream', 'cream cheese',
            'UHT-milk', 'beverages', 'bottled water', 'tea', 'soft drinks',
            'sparkling water', 'fruit juice', 'energy drinks', 'protein bars',
            'nuts', 'dried fruit', 'cereal', 'oatmeal', 'pancake mix',
            'syrup', 'honey', 'jam', 'peanut butter', 'chips', 'popcorn',
            'pretzels', 'crackers', 'bread', 'bagels', 'muffins',
            'croissants', 'pastries', 'donuts', 'waffles', 'pancakes'
        ]
        
        # Generate transactions with realistic patterns
        n_transactions = 9835
        transactions = []
        
        # Define some common association patterns
        patterns = {
            'dairy': ['whole milk', 'yogurt', 'butter', 'cheese', 'cream'],
            'bakery': ['bread', 'rolls/buns', 'pastry', 'cake', 'cookies'],
            'beverages': ['soda', 'bottled water', 'juice', 'coffee', 'tea'],
            'vegetables': ['other vegetables', 'root vegetables', 'potato products', 'onions'],
            'snacks': ['chips', 'popcorn', 'pretzels', 'crackers', 'salty snack'],
            'alcohol': ['bottled beer', 'wine', 'liquor'],
            'breakfast': ['eggs', 'milk', 'bread', 'cereal', 'coffee']
        }
        
        for i in range(n_transactions):
            # Determine basket size (realistic distribution)
            basket_size = np.random.choice([1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 
                                        p=[0.05, 0.15, 0.25, 0.20, 0.15, 0.10, 0.05, 0.03, 0.015, 0.005])
            
            # Start with a random pattern or random items
            if np.random.random() < 0.7:  # 70% chance of following a pattern
                pattern_name = np.random.choice(list(patterns.keys()))
                pattern_items = patterns[pattern_name]
                
                # Select items from the pattern
                n_pattern_items = min(basket_size, len(pattern_items))
                selected_items = np.random.choice(pattern_items, n_pattern_items, replace=False).tolist()
                
                # Add random items if basket not full
                if len(selected_items) < basket_size:
                    remaining_items = [item for item in items if item not in selected_items]
                    additional_items = np.random.choice(remaining_items, 
                                                     basket_size - len(selected_items), 
                                                     replace=False).tolist()
                    selected_items.extend(additional_items)
            else:
                # Random basket
                selected_items = np.random.choice(items, basket_size, replace=False).tolist()
            
            transactions.append(selected_items)
        
        # Create DataFrame
        self.transaction_data = transactions
        self.data = pd.DataFrame({'transaction_id': range(len(transactions)),
                                'items': transactions})
        
        print(f"Dataset loaded successfully!")
        print(f"Total transactions: {len(transactions)}")
        print(f"Unique items: {len(items)}")
        print(f"Average basket size: {np.mean([len(t) for t in transactions]):.2f}")
        
        return self.data
    
    def prepare_data(self):
        """
        Prepare data for Apriori algorithm using TransactionEncoder
        """
        print("\n" + "=" * 60)
        print("PREPARING DATA FOR APRIORI")
        print("=" * 60)
        
        # Use TransactionEncoder to convert transactions to one-hot encoded format
        te = TransactionEncoder()
        te_ary = te.fit(self.transaction_data).transform(self.transaction_data)
        self.encoded_data = pd.DataFrame(te_ary, columns=te.columns_)
        
        print(f"Data prepared for analysis!")
        print(f"Encoded data shape: {self.encoded_data.shape}")
        print(f"Sparsity: {(1 - self.encoded_data.sum().sum() / self.encoded_data.size) * 100:.2f}%")
        
        return self.encoded_data
    
    def run_apriori(self, min_support=0.001, min_confidence=0.8):
        """
        Run Apriori algorithm to find frequent itemsets and association rules
        """
        print("\n" + "=" * 60)
        print("RUNNING APRIORI ALGORITHM")
        print("=" * 60)
        
        # Find frequent itemsets
        self.frequent_itemsets = apriori(self.encoded_data, 
                                       min_support=min_support, 
                                       use_colnames=True)
        
        print(f"Frequent itemsets found: {len(self.frequent_itemsets)}")
        
        # Generate association rules
        self.rules = association_rules(self.frequent_itemsets, 
                                    metric="confidence", 
                                    min_threshold=min_confidence)
        
        # Add lift column
        self.rules['lift'] = self.rules['lift'].round(3)
        self.rules['confidence'] = self.rules['confidence'].round(3)
        self.rules['support'] = self.rules['support'].round(3)
        
        print(f"Association rules generated: {len(self.rules)}")
        
        # Sort rules by lift
        self.rules = self.rules.sort_values('lift', ascending=False)
        
        return self.rules
    
    def analyze_results(self):
        """
        Analyze and summarize the results
        """
        print("\n" + "=" * 60)
        print("ANALYZING RESULTS")
        print("=" * 60)
        
        # Store key metrics
        self.results['total_transactions'] = len(self.transaction_data)
        self.results['unique_items'] = len(self.encoded_data.columns)
        self.results['total_rules'] = len(self.rules)
        self.results['avg_basket_size'] = np.mean([len(t) for t in self.transaction_data])
        
        # Top rules by different metrics
        self.results['top_rules_lift'] = self.rules.nlargest(10, 'lift')
        self.results['top_rules_confidence'] = self.rules.nlargest(10, 'confidence')
        self.results['top_rules_support'] = self.rules.nlargest(10, 'support')
        
        # Item frequency analysis
        item_frequencies = self.encoded_data.sum().sort_values(ascending=False)
        self.results['top_items'] = item_frequencies.head(20)
        
        print(f"Analysis complete!")
        print(f"Top 10 rules by lift:")
        print(self.results['top_rules_lift'][['antecedents', 'consequents', 'support', 'confidence', 'lift']].head())
        
        return self.results
    
    def create_visualizations(self):
        """
        Create comprehensive visualizations - all at once!
        """
        print("\n" + "=" * 60)
        print("CREATING ALL VISUALIZATIONS")
        print("=" * 60)
        
        # Create output directory
        import os
        if not os.path.exists('output/plots'):
            os.makedirs('output/plots', exist_ok=True)
        
        # Create subplots for multiple visualizations
        fig, axes = plt.subplots(2, 3, figsize=(18, 12))
        fig.suptitle('Market Basket Analysis - Complete Visualization Dashboard', fontsize=16)
        
        # 1. Top 20 Items Frequency Plot (top-left)
        ax1 = axes[0, 0]
        self.results['top_items'].head(15).plot(kind='bar', ax=ax1, color='skyblue')
        ax1.set_title('Top 15 Most Frequent Items')
        ax1.set_xlabel('Items')
        ax1.set_ylabel('Frequency')
        ax1.tick_params(axis='x', rotation=45)
        
        # 2. Rules Scatter Plot (top-middle)
        ax2 = axes[0, 1]
        scatter = ax2.scatter(self.rules['support'], self.rules['confidence'], 
                            c=self.rules['lift'], cmap='viridis', alpha=0.6, s=30)
        ax2.set_xlabel('Support')
        ax2.set_ylabel('Confidence')
        ax2.set_title('Rules: Support vs Confidence')
        
        # 3. Top Rules by Lift (top-right)
        ax3 = axes[0, 2]
        top_10_rules = self.results['top_rules_lift'].head(8)
        y_pos = range(len(top_10_rules))
        ax3.barh(y_pos, top_10_rules['lift'], color='lightcoral')
        ax3.set_yticks(y_pos)
        ax3.set_yticklabels([f"{list(rule['antecedents'])[0]} → {list(rule['consequents'])[0]}" 
                           for _, rule in top_10_rules.iterrows()], fontsize=8)
        ax3.set_xlabel('Lift')
        ax3.set_title('Top 8 Rules by Lift')
        
        # 4. Basket Size Distribution (bottom-left)
        ax4 = axes[1, 0]
        basket_sizes = [len(t) for t in self.transaction_data]
        ax4.hist(basket_sizes, bins=range(1, min(15, max(basket_sizes) + 2)), alpha=0.7, color='lightgreen')
        ax4.set_xlabel('Basket Size')
        ax4.set_ylabel('Frequency')
        ax4.set_title('Basket Size Distribution')
        
        # 5. Support Distribution (bottom-middle)
        ax5 = axes[1, 1]
        ax5.hist(self.rules['support'], bins=15, alpha=0.7, color='orange')
        ax5.set_xlabel('Support')
        ax5.set_ylabel('Frequency')
        ax5.set_title('Rule Support Distribution')
        
        # 6. Confidence Distribution (bottom-right)
        ax6 = axes[1, 2]
        ax6.hist(self.rules['confidence'], bins=15, alpha=0.7, color='purple')
        ax6.set_xlabel('Confidence')
        ax6.set_ylabel('Frequency')
        ax6.set_title('Rule Confidence Distribution')
        
        plt.tight_layout()
        
        # Save the complete dashboard
        plt.savefig('output/plots/complete_dashboard.png', dpi=300, bbox_inches='tight')
        plt.show()
        
        # Also create individual high-quality plots
        print("Creating individual high-quality plots...")
        
        # Individual Plot 1: Top Items
        plt.figure(figsize=(14, 8))
        self.results['top_items'].plot(kind='bar', color='steelblue')
        plt.title('Top 20 Most Frequent Items', fontsize=16)
        plt.xlabel('Items', fontsize=12)
        plt.ylabel('Frequency', fontsize=12)
        plt.xticks(rotation=45, ha='right')
        plt.grid(axis='y', alpha=0.3)
        plt.tight_layout()
        plt.savefig('output/plots/top20_items_detailed.png', dpi=300, bbox_inches='tight')
        
        # Individual Plot 2: Rules Scatter with better formatting
        plt.figure(figsize=(12, 8))
        scatter = plt.scatter(self.rules['support'], self.rules['confidence'], 
                            c=self.rules['lift'], cmap='plasma', alpha=0.7, s=50, edgecolors='black', linewidth=0.5)
        plt.colorbar(scatter, label='Lift')
        plt.xlabel('Support', fontsize=12)
        plt.ylabel('Confidence', fontsize=12)
        plt.title('Association Rules: Support vs Confidence (Color = Lift)', fontsize=16)
        plt.grid(alpha=0.3)
        plt.tight_layout()
        plt.savefig('output/plots/rules_scatter_detailed.png', dpi=300, bbox_inches='tight')
        
        # Individual Plot 3: Network-style visualization
        plt.figure(figsize=(16, 10))
        
        # Create a network graph of top associations
        G = nx.Graph()
        top_rules = self.results['top_rules_lift'].head(15)
        
        for _, rule in top_rules.iterrows():
            antecedents = list(rule['antecedents'])
            consequents = list(rule['consequents'])
            if len(antecedents) == 1 and len(consequents) == 1:
                G.add_edge(antecedents[0], consequents[0], weight=rule['lift'])
        
        pos = nx.spring_layout(G, k=3, iterations=50)
        
        # Draw nodes
        node_sizes = [self.results['top_items'].get(node, 1) * 20 for node in G.nodes()]
        nx.draw_networkx_nodes(G, pos, node_size=node_sizes, node_color='lightblue', alpha=0.8)
        
        # Draw edges with thickness based on lift
        edges = G.edges()
        edge_weights = [G[u][v]['weight'] for u, v in edges]
        nx.draw_networkx_edges(G, pos, width=[w/2 for w in edge_weights], alpha=0.6, edge_color='red')
        
        # Draw labels
        nx.draw_networkx_labels(G, pos, font_size=8, font_weight='bold')
        
        plt.title('Network Graph of Top 15 Item Associations', fontsize=16)
        plt.axis('off')
        plt.tight_layout()
        plt.savefig('output/plots/network_graph.png', dpi=300, bbox_inches='tight')
        
        plt.show()
        
        print("✓ Complete dashboard saved: output/plots/complete_dashboard.png")
        print("✓ Detailed plots saved: output/plots/*_detailed.png")
        print("✓ Network graph saved: output/plots/network_graph.png")
        print(f"✓ Total visualizations created: 8 plots")
    
    def generate_business_insights(self):
        """
        Generate business insights and recommendations
        """
        print("\n" + "=" * 60)
        print("GENERATING BUSINESS INSIGHTS")
        print("=" * 60)
        
        insights = []
        
        # High lift rules (strong associations)
        high_lift_rules = self.rules[self.rules['lift'] > 2.0]
        insights.append(f"Found {len(high_lift_rules)} strong association rules (lift > 2.0)")
        
        # High confidence rules (reliable predictions)
        high_conf_rules = self.rules[self.rules['confidence'] > 0.9]
        insights.append(f"Found {len(high_conf_rules)} highly reliable rules (confidence > 90%)")
        
        # Common item pairs
        item_pairs = []
        for _, rule in self.rules.head(20).iterrows():
            antecedents = list(rule['antecedents'])
            consequents = list(rule['consequents'])
            if len(antecedents) == 1 and len(consequents) == 1:
                item_pairs.append(f"{antecedents[0]} + {consequents[0]}")
        
        insights.append("Top item associations:")
        insights.extend([f"  • {pair}" for pair in item_pairs[:5]])
        
        # Recommendations
        recommendations = [
            "Bundle frequently purchased items together",
            "Place complementary items in close proximity",
            "Create promotional deals for high-lift associations",
            "Use high-confidence rules for recommendation systems",
            "Optimize inventory based on co-purchasing patterns"
        ]
        
        print("BUSINESS INSIGHTS:")
        for insight in insights:
            print(f"  • {insight}")
        
        print("\nRECOMMENDATIONS:")
        for rec in recommendations:
            print(f"  • {rec}")
        
        # Save insights to file
        with open('output/business_insights.txt', 'w') as f:
            f.write("MARKET BASKET ANALYSIS - BUSINESS INSIGHTS\n")
            f.write("=" * 50 + "\n\n")
            f.write("KEY INSIGHTS:\n")
            for insight in insights:
                f.write(f"  • {insight}\n")
            f.write("\nRECOMMENDATIONS:\n")
            for rec in recommendations:
                f.write(f"  • {rec}\n")
        
        return insights, recommendations
    
    def save_results(self):
        """
        Save all results to files
        """
        print("\n" + "=" * 60)
        print("SAVING RESULTS")
        print("=" * 60)
        
        # Create output directory
        import os
        if not os.path.exists('output/results'):
            os.makedirs('output/results', exist_ok=True)
        
        # Save rules
        self.rules.to_csv('output/results/association_rules.csv', index=False)
        
        # Save frequent itemsets
        self.frequent_itemsets.to_csv('output/results/frequent_itemsets.csv', index=False)
        
        # Save top items
        self.results['top_items'].to_csv('output/results/top_items.csv')
        
        # Save summary
        with open('output/results/analysis_summary.txt', 'w') as f:
            f.write("MARKET BASKET ANALYSIS - SUMMARY\n")
            f.write("=" * 40 + "\n\n")
            f.write(f"Total Transactions: {self.results['total_transactions']}\n")
            f.write(f"Unique Items: {self.results['unique_items']}\n")
            f.write(f"Total Rules: {self.results['total_rules']}\n")
            f.write(f"Average Basket Size: {self.results['avg_basket_size']:.2f}\n")
        
        print("Results saved to output/results/")
    
    def run_complete_analysis(self):
        """
        Run the complete market basket analysis pipeline
        """
        print("STARTING COMPLETE MARKET BASKET ANALYSIS")
        print("=" * 60)
        
        # Step 1: Load data
        self.load_groceries_data()
        
        # Step 2: Prepare data
        self.prepare_data()
        
        # Step 3: Run Apriori
        self.run_apriori()
        
        # Step 4: Analyze results
        self.analyze_results()
        
        # Step 5: Create visualizations
        self.create_visualizations()
        
        # Step 6: Generate business insights
        self.generate_business_insights()
        
        # Step 7: Save results
        self.save_results()
        
        print("\n" + "=" * 60)
        print("ANALYSIS COMPLETE!")
        print("=" * 60)
        print("Check output/ folder for plots and results")


def main():
    """
    Main function to run the analysis
    """
    # Create and run analysis
    mba = MarketBasketAnalysis()
    mba.run_complete_analysis()


if __name__ == "__main__":
    main()
