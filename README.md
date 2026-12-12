pc25-m3-group4/
├── pc25-m3-group4.Rproj               # RStudio project file (sets relative working directory)
├── README.md                          # Project documentation and reproduction guide
├── report.Rmd                         # R Markdown source for the full technical report
├── report.html                        # Rendered standalone HTML technical report
├── dashboard.Rmd                      # R Markdown / flexdashboard source for interactive visuals
├── dashboard.html                     # Rendered standalone HTML interactive dashboard
├── slides_outline.md                  # Structured presentation deck outline for project defense
├── slides/
│   └── final_presentation.pdf         # Exported 10-slide Canva defense presentation
├── scripts/
│   └── 01_cleaning.R                  # Data ingestion, validation, merging, and feature engineering
└── data/
    ├── raw/
    │   ├── data_inventory.csv                 # Metadata and variable dictionary for raw sources
    │   ├── D1_primary_corn_production.csv     # Primary provincial corn production & yield records
    │   ├── D2_supplementary_climate.csv       # Provincial agroclimatic observations
    │   ├── D3_timeseries_retail_price.csv     # Historical monthly yellow corn retail prices
    │   └── D4_validation_corn_production.csv  # Out-of-sample validation production records
    └── processed/
        ├── analysis_data.csv / .rds           # Merged provincial panel dataset (n = 1,440)
        ├── cleaning_log.csv / .rds            # Automated data-cleaning audit trail
        ├── timeseries_clean.csv / .rds        # Cleaned monthly retail price series
        └── validation_data.csv / .rds         # Processed holdout validation dataset
