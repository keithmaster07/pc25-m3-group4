# Presentation Outline — PC25 Milestone 3 (Group 4)

**Presentation Format:** 10-Slide Canva Presentation (exported as `slides/final_presentation.pdf`) + Live Flexdashboard Walkthrough (`dashboard.html`)  
**Project Title:** Philippine Provincial Corn Yield, Agroclimatology, and Yellow Corn Retail Price Dynamics (2015–2026)  
**Repository:** https://github.com/keithmaster07/pc25-m3-group4  

---

## Speaker Allocation & Pacing (~15 Minutes Total + 10 Minutes Q&A)

- **Christian Keith Arreglo:** Slides 1–4 (Title, Project Overview, Data Sources, Finding 1: Irrigation Advantage)
- **Earl Vincent Gentiroy:** Slides 5–7 (Finding 2: Weather & Farm Drivers, Retail Price STL Decomposition, 12-Month Price Forecast)
- **Peter John Delos Santos:** Slides 8–10 (Live Demo of `dashboard.html` & GitHub Repository, Practical Takeaways & Limitations, Closing)

---

## Slide-by-Slide Structure (10 Slides)

### Slide 1: Title Slide (Christian Keith Arreglo)
- **Title:** Philippine Provincial Corn Yield: Agroclimatology & Yellow Corn Retail Price Dynamics (2015–2026)
- **Subtitle:** PC25 Milestone 3 — Group 4
- **Presenters:** Christian Keith Arreglo, Earl Vincent Gentiroy, Peter John Delos Santos
- **Repository Link:** `https://github.com/keithmaster07/pc25-m3-group4`

### Slide 2: Project Overview — Why This Matters & What We Looked At (Christian Keith Arreglo)
- **The Problem:** Yellow corn is essential to Philippine food security and livestock feed, yet provincial yields and retail prices fluctuate across regions and seasons.
- **Our 3 Research Questions:**
  1. **Irrigation Advantage:** How much does irrigation improve corn yield compared to rainfed farming?
  2. **Weather & Farm Inputs:** How strongly do rainfall, temperature changes, and farm inputs influence provincial corn yield?
  3. **Price Forecasting:** Can monthly yellow corn retail prices be reliably forecasted?

### Slide 3: Our Data & How They Connect (Christian Keith Arreglo)
- **The Four Datasets (`D1`–`D4`):**
  - `D1` (Primary): Main provincial corn yield dataset (`n = 1,440` panel records).
  - `D2` (Supplementary): Provincial agroclimatic and agricultural variables.
  - `D3` (Time Series): Monthly yellow corn retail prices (`2018–2026`).
  - `D4` (Validation): Independent holdout production dataset (`2025–2026`, `n = 288`).
- **Sources:** Philippine Statistics Authority (PSA OpenSTAT) & NASA POWER Agroclimatology.
- **Connection:** Cleaned and merged via `scripts/01_cleaning.R` using shared provincial and time identifiers.

### Slide 4: Key Finding 1 — The Irrigation Advantage (Christian Keith Arreglo)
- **Visual:** *Figure 2: Corn Yield Comparison Across Ecosystems and Island Groups* (Luzon, Visayas, Mindanao).
- **Key Metrics:**
  - **Irrigated Average Yield:** `4.12 MT/ha`
  - **Rainfed Average Yield:** `3.45 MT/ha`
- **Key Insights:** Irrigated farms demonstrate ~19% higher average yield than rainfed farms, confirmed statistically significant via Welch two-sample t-test.

### Slide 5: Key Finding 2 — Weather & Farm Drivers (Earl Vincent Gentiroy)
- **Visuals:** *Figure 3: Annual Rainfall vs. Provincial Corn Yield by Ecosystem* + *Table 12: Out-of-Sample Predictive Accuracy*.
- **Climate & Ecosystem Relationships:**
  - Annual rainfall correlation: `r = +0.26` (positive).
  - Mean annual temperature correlation: `r = -0.26` (negative).
  - Rainfed penalty: `~0.63 MT/ha` lower yield than irrigated farms, holding other variables constant.
- **Predictive Model Performance:**
  - Multiple Linear Regression: `Adjusted R² ≈ 0.68` (`D1` Test RMSE = `0.3568 MT/ha`; `D4` External Validation RMSE = `0.3311 MT/ha`).
  - Logistic Regression Classification Accuracy: `> 80%`.

### Slide 6: Retail Price Forecasting — STL Decomposition (Earl Vincent Gentiroy)
- **Visual:** *Figure 10: STL Decomposition of Monthly Yellow Corn Retail Price (2018–2026)*.
- **Decomposition Takeaways:**
  - **Trend:** Upward trajectory from `~PHP 21.50/kg` (2018) to `> PHP 33.00/kg` (2026), with a surge in 2022–2023.
  - **Seasonal Pattern:** Clear 12-month cycle—prices peak during lean planting months (`March–May`) and dip during main harvest (`August–October`).
  - **Remainder:** Short-term random fluctuations around `PHP 0.50/kg`.

### Slide 7: 12-Month Retail Price Forecast (Earl Vincent Gentiroy)
- **Visuals:** *Figure 13: 12-Month Ahead Retail Price Forecast (Auto ARIMA)* + *Table 19: 12-Month Holdout Forecast Accuracy Comparison (2026 Test Year)*.
- **Model Comparison:**
  - **Auto ARIMA (Best):** `RMSE = 0.584 PHP/kg`, `MAPE = 1.534%`
  - **ETS:** `RMSE = 0.631 PHP/kg`, `MAPE = 1.610%`
  - **Seasonal Naive:** `RMSE = 1.951 PHP/kg`, `MAPE = 5.562%`
- **2027 Outlook:** Projected retail price range of `PHP 33.56–36.37/kg`.

### Slide 8: Live Demo — Interactive Dashboard & GitHub (Peter John Delos Santos)
- **Live Walkthrough:**
  1. Switch to `dashboard.html` in Chrome to demonstrate interactive KPI value boxes, regional yield comparisons, climate scatter plots, and forecast intervals.
  2. Showcase the reproducible GitHub repository (`https://github.com/keithmaster07/pc25-m3-group4`) including `.Rproj`, `scripts/01_cleaning.R`, `report.Rmd`, and `dashboard.Rmd`.

### Slide 9: Practical Takeaways & Limitations (Peter John Delos Santos)
- **Recommendations:**
  1. **Expand Irrigation Access:** Prioritize small-scale irrigation in rainfed Luzon and Mindanao provinces.
  2. **Promote Climate
