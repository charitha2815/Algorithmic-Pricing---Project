# Algorithmic-Pricing---Project

## Repository Structure
* `pricing_analysis.sql` — Standalone SQL queries for category-level pricing benchmarks and month-over-month revenue ranking.
* `Week1_Causal_Graph_and_SQL.ipynb` — Exploratory SQL metrics, Causal DAG visualization, and pre/post-treatment dataset splitting.
* `Week2_Synthetic_Control_and_DML.ipynb` — Double Machine Learning (DML) ATE estimation and Synthetic Control MSPE validation.
* `Week3_Sensitivity_and_PowerBI_Export.ipynb` — Robustness sensitivity testing and counterfactual data export (`powerbi_pricing_results.csv`).
* `Pricing_Dashboard.pbix` — Interactive Power BI executive report featuring custom DAX lift measures and category diagnostics.
* `Causal_Pricing_Report.pdf` — Final executive summary and business recommendation report.
* `EXECUTIVE_SUMMARY.md` & `BUSINESS_RECOMMENDATIONS.md` — Key financial outcomes (+$55.05K lift) and category-level pricing strategies.
* `CAUSAL_METHODOLOGY.md`, `PREPROCESSING.md` & `MODEL_METRICS.md` — Technical notes on feature scaling, DoWhy DAG, EconML DML, and MSPE validation.
* `DAX_MEASURES.md` — Power BI DAX formulas for revenue lift calculation.
* `Casual_DAG.png` — Directed Acyclic Graph illustrating causal relationships between price, rating, and demand.
* 
## Key Highlights & Validation
* **Spillover Control:** Eliminated competitor pricing spillover bias using causal inference.
* **Dataset Size:** 676 retail transaction records across multiple product categories.
* **Pre-Treatment vs. Post-Treatment Split:** 321 baseline records vs. 355 intervention records.
* **Data Validation:** Verified missing values, schema consistency, and outlier bounds prior to modeling.
* **Feature Scaling:** Benchmarked Min-Max Normalization and Z-Score Standardization for price elasticity.
* **Dec 29 (Report Finalization):** Compiled 3-page executive PDF report with cover page and visual diagnostics.
* **Dec 30 (Mid-Review Evaluation):** Completed Week 1–2 review presentation and integrated mentor feedback on feature scaling.

## Key Takeaways
* Dynamic pricing works best in high-elasticity categories like `computers_accessories` and `watches_gifts`.
* Price-sensitive segments like `garden_tools` require competitor-matched pricing to prevent volume loss.
* Combining SQL benchmarking, Causal ML, and Power BI DAX provides an auditable decision engine.

## Future Scope
* Automate daily pricing ingestion pipelines using scheduled SQL workflows.
* Expand synthetic control testing across multi-region retail datasets.




