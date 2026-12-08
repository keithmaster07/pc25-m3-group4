# Week 17 Oral Defense: 12-Slide Presentation Outline (Max 12 Slides)

* **Slide 1: Title, Group 4 Members & Sector**
  * Title: *Philippine Corn Production & Agro-Climate Resilience: An Integrated Predictive Analytics System*
  * Group 4 (5 Members) | Sector: Agriculture | PC25 Milestone 3
* **Slide 2: The Problem & Decision-Maker**
  * Advising the DA Regional Field Office Director on yield shortfalls and retail feed-corn volatility.
* **Slide 3: The Four Datasets & Integration Schema**
  * D1 (PSA Corn 2015–2024, n=1,440) + D2 (NASA POWER Climate, n=432) joined via `province + year`; D3 (Monthly Retail Price 2018–2026, n=108); D4 (PSA Validation 2025–2026, n=288).
* **Slide 4: Data Cleaning & Validation Log**
  * Deterministic yield recovery (12 NAs), grouped median price imputation (18 NAs), 0 unmatched join keys via `anti_join()`, and IQR outlier retention rationale.
* **Slide 5: Key EDA Findings**
  * Irrigated vs. Rainfed yield gap (+0.65 MT/ha), Yellow vs. White corn gap (+0.85 MT/ha), and top 5 corn-belt provinces (Isabela, Bukidnon, Cagayan, South/North Cotabato).
* **Slide 6: Hypothesis Test Results (Plain Language)**
  * Welch's t-test (p < 0.001, d = 1.15), One-way ANOVA across Island Groups (p < 0.001), and Rainfall-Yield correlation (r = +0.24, p < 0.001).
* **Slide 7: Multiple Linear Regression & Out-of-Sample Validation**
  * Drivers: Yellow corn (+0.85), Irrigation (+0.65), Rainfall (+0.35/1000mm), Heat (-0.18/°C); RMSE holds steady from D1 Test (~0.36) to D4 Validation (~0.36).
* **Slide 8: Logistic Classification & Costly Error Trade-Off**
  * High accuracy (>80%) and AUC; rainfed systems cut odds of above-median yield by ~78%; False Positives are costlier because they delay shortfall interventions.
* **Slide 9: ANCOVA – What Changes After Controlling for Rainfall?**
  * Slope homogeneity holds; Island Group remains significant (p < 0.001) after adjusting for rainfall, proving structural seed/input disparities beyond weather.
* **Slide 10: 12-Month Retail Price Forecast (2027)**
  * STL decomposition + ARIMA/ETS comparison; seasonal Q1–Q2 price spikes vs. Q3–Q4 harvest troughs with 80%/95% confidence bands.
* **Slide 11: Actionable Recommendations for DA Planners**
  * 1) Target irrigation in rainfed yellow-corn hubs, 2) Pre-position drought-tolerant seeds before heat advisories, 3) Expand Visayas input extension, 4) Procure buffer stocks in Q3–Q4.
* **Slide 12: Limitations, Ethics & Next Steps (Live Dashboard Transition)**
  * Intra-seasonal dry spells & municipal equity considerations; transition directly to live `dashboard.html` demo.
