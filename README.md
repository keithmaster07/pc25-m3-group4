# PC25 Milestone 3: Philippine Corn Production & Agro-Climate Resilience

## Group 4 Members & Roles
* **Juan Dela Cruz** – Project Lead, Data Acquisition & Cleaning (`01_cleaning.R`, GitHub Repo)
* **Maria Santos** – Exploratory Data Analysis & Visualization (Part B, `dashboard.Rmd`)
* **Carlos Reyes** – Hypothesis Testing & ANCOVA Modeling (Parts C & G)
* **Angela Bautista** – Linear & Logistic Predictive Modeling & Diagnostics (Parts D, E, F)
* **Paolo Mendoza** – Time-Series Forecasting, Executive Summary & Slide Deck (Parts H & I)

## Sector & Decision-Maker
* **Sector:** Agriculture
* **Decision-Maker:** Department of Agriculture (DA) Regional Field Office Director & Provincial Agriculturists

## Repository Structure
```text
pc25-m3-group4/
├── README.md
├── report.Rmd
├── report.html
├── dashboard.Rmd
├── dashboard.html
├── data/
│   ├── raw/                # Untouched raw CSVs (D1 to D4)
│   ├── processed/          # Cleaned RDS/CSV outputs from 01_cleaning.R
│   └── data_inventory.csv
├── scripts/
│   └── 01_cleaning.R
├── figures/
└── slides/
    └── final_presentation.pdf
```

## How to Reproduce
1. Open the project folder in RStudio.
2. Place the raw datasets (`D1_primary_corn_production.csv`, `D2_supplementary_climate.csv`, `D3_timeseries_retail_price.csv`, `D4_validation_corn_production.csv`) inside `data/raw/`.
3. Run `source("scripts/01_cleaning.R")` to generate all cleaned `.rds` and `.csv` tables in `data/processed/`.
4. Knit `report.Rmd` to produce `report.html`.
5. Knit `dashboard.Rmd` to produce `dashboard.html`.

## Dataset Links
* **D1 & D4:** PSA OpenSTAT – Corn Volume of Production and Area Harvested (`https://openstat.psa.gov.ph`)
* **D2:** NASA POWER Data Access Viewer – Agroclimatology (`https://power.larc.nasa.gov/data-access-viewer/`)
* **D3:** PSA OpenSTAT – Monthly Retail Prices of Agricultural Commodities (`https://openstat.psa.gov.ph`)
