# Causal Inference & Validation Methodology
* **Causal DAG (`DoWhy`):** Controlled for external confounders including competitor pricing (`comp_1`) and product rating (`product_score`).
* **Double Machine Learning (`EconML`):** Estimated unbiased Average Treatment Effect (ATE) using Random Forest regressors.
* **Model Validation:** Synthetic Control counterfactual baseline validated with Mean Squared Prediction Error (`MSPE = 370.67`) and `random_common_cause` sensitivity refutation tests.
