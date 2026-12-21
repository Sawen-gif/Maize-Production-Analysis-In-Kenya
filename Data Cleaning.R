# Maize-Production-Analysis-In-Kenya
Trends and Determinants of County-Level Maize Productivity in Kenya.(2012-2020)
## 1. Maize Dataset Cleaning and Preparation

### Overview
This script performs initial data cleaning and preparation of the maize production dataset. It standardizes variable names, handles missing values, converts variables into appropriate data types, and provides a sensitivity option for excluding flagged observations.

### Libraries Used
- `readxl` – Importing Excel datasets.
- `dplyr` – Data manipulation and cleaning.
- `tidyr` – Data tidying.

### R Code

```r
# ---- 1. LOAD REQUIRED LIBRARIES ----

library(readxl)
library(dplyr)
library(tidyr)

# Load the cleaned dataset
maize <- MAIZE_CLEAN

# Sensitivity check:
# TRUE drops rows flagged as suspicious during cleaning
exclude_flagged <- FALSE


# ---- 2. DATA PREPARATION ----

maize <- MAIZE_CLEAN %>%
  rename(
    Area = Area_ha,
    Production = Production_mt,
    Yield = Yield_mt_ha
  ) %>%
  mutate(
    County = factor(trimws(County)),
    Year = as.integer(Year),
    Flag = ifelse(is.na(Flag), "", Flag)
  )


# ---- 3. IDENTIFY MISSING VALUES ----

# Display observations with missing Area or Production
print(
  maize %>%
    filter(is.na(Area) | is.na(Production))
)


# ---- 4. INSPECT FLAGGED OBSERVATIONS ----

# Count observations flagged during cleaning
print(table(maize$Flag))


# ---- 5. HANDLE MISSING VALUES ----

# Retain complete records for Area and Production
maize <- maize %>%
  filter(!is.na(Area), !is.na(Production))


# ---- 6. OPTIONAL EXCLUSION OF FLAGGED RECORDS ----

if (exclude_flagged) {
  maize <- maize %>%
    filter(Flag == "")
}


# ---- 7. FINAL DATASET CHECK ----

# Remove unused county factor levels
maize$County <- droplevels(maize$County)

# Display final dataset information
cat(
  "Observations:", nrow(maize),
  "Counties:", nlevels(maize$County), "\n"
)

# Expected: 374 observations, 47 counties
```

### Cleaning Procedures

1. **Variable Standardization:** Renamed Area_ha, Production_mt and Yield_mt_ha to simpler variable names.

2. **Data Type Conversion:** Converted County into a factor and Year into an integer.

3. **Missing Value Inspection:** Identified observations with missing Area or Production values.

4. **Flag Inspection:** Examined records flagged during the initial cleaning process.

5. **Missing Value Treatment:** Removed observations with missing Area or Production values.

6. **Sensitivity Analysis:** Included an optional mechanism for excluding flagged observations.

7. **Final Validation:** Checked the remaining number of observations and counties.

### Expected Output
- Observations: 374
- Counties: 47

*Note: These are the expected counts from the original script and should be confirmed against the actual dataset.*
