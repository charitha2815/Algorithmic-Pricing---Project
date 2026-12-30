# Power BI DAX Measures
* `Actual Revenue = SUM(powerbi_pricing_results[total_price])`
* `Counterfactual Revenue = SUM(powerbi_pricing_results[predicted_counterfactual_revenue])`
* `Causal Revenue Lift = [Actual Revenue] - [Counterfactual Revenue]`
* `Revenue Lift % = DIVIDE([Causal Revenue Lift], [Counterfactual Revenue], 0)`
