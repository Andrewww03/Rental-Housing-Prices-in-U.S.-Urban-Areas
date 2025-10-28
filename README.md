# Rental Housing Prices in U.S. Urban Areas  
Stata | Status: In progress | License: Educational Use  

This project examines the determinants of rental housing prices in major U.S. urban areas using econometric modeling and regression analysis in Stata.  
It was developed as part of my Econometrics coursework at **Washington State University Vancouver**, and it demonstrates my ability to perform data preparation, variable transformation, regression modeling, and statistical diagnostics.

---

## Project Overview  
The dataset includes region-level data containing key economic and demographic indicators that influence rental prices across U.S. metropolitan areas.  
The analysis focuses on identifying which factors most strongly affect housing affordability and rent growth.

### Key Variables:
- **Median_Rent (Y):** Average rent price per region (dependent variable)  
- **Household_Income:** Median household income (continuous)  
- **HighIncome:** Dummy variable representing high-income areas (binary)  
- **Population:** Regional population size  
- **Mortgage_Rate:** Average mortgage interest rate  
- **Construction_Cost_Index:** Measure of construction expense pressure  

**Dataset Source:** Compiled from publicly available U.S. housing market and census data.

---

## Research Question  
What are the key economic and demographic factors that influence rental housing prices in U.S. urban areas, and how do these relationships differ across income groups?

---

## Objectives  
- Model the relationship between rent prices and income, population, and housing supply.  
- Test for **multicollinearity** between explanatory variables.  
- Evaluate the role of income group (dummy variable) and its interaction with income on rent prices.  
- Interpret the econometric results and discuss policy implications.

---

## Data Cleaning & Preparation  
Steps performed before running regressions:
- Verified numeric consistency and handled missing values.  
- Created dummy variable `HighIncome` (1 = above-average income, 0 = below).  
- Generated interaction term `HighIncome_HouseholdIncome` to measure differences across income groups.  
- Checked for multicollinearity using the `estat vif` command in Stata (Lab 9).  
- Ensured variables were appropriately scaled for regression analysis.  

---

## Methods & Implementation  
The analysis was conducted using **Stata**, through three regression models:

1. **Model 1:** Simple regression of rent on income dummy variable.  
2. **Model 2:** Multiple regression including both dummy and continuous variables.  
3. **Model 3:** Interaction model to test how income effects differ across income groups.  

Diagnostic tests (Lab 9) assessed multicollinearity and model stability.

---

## Results Summary  
| Model | Description | R² | Key Findings |
|--------|--------------|----|---------------|
| Model 1 | Rent ~ HighIncome | 0.64 | High-income areas have significantly higher rents (p < 0.05). |
| Model 2 | Rent ~ HighIncome + Household_Income | 0.99 | Income strongly predicts rent levels; dummy variable loses significance. |
| Model 3 | Rent ~ HighIncome + Household_Income + Interaction | 0.993 | Interaction shows income affects rent differently in high-income regions. |

**Multicollinearity:** Present between `HighIncome` and `Household_Income`, but overall model fit remains strong.  

---

## Tools & Software  
- **Stata 18** – Econometric modeling and statistical diagnostics  
- **Microsoft Excel** – Data preparation and organization  
- **Microsoft Word** – Report documentation  

---

## Repository Contents  
### `code/`
- **Andrew_Lal_LAB09.do** – Tests for multicollinearity and variable relationships  
- **Andrew_Lal_LAB10.do** – Creates dummy and interaction variables; runs regressions  

### `data/`
- **Andrew_Lal_Phase02.xlsx** – Cleaned dataset used for the analysis  

### `reports/`
- **Andrew_Lal_Phase01.pdf** – Research proposal and economic theory background  
- **Andrew_Lal_Phase02.pdf** – Data description and model specification  
- **Andrew_Lal_LAB10.docx** – Regression results and interpretations  

---

## Future Improvements  
- Extend dataset with time-series rent data for panel analysis.  
- Include variables for housing policy effects or construction permits.  
- Test for heteroskedasticity and potential endogeneity.  
- Visualize regression results using Python or R for enhanced presentation.

---

## Author  
**Andrew Lal**  
B.S. in Data Analytics — Washington State University Vancouver  
📧 Main: andrewlal03@yahoo.com  
📧 School: andrew.lal@wsu.edu  
🔗 [LinkedIn](https://www.linkedin.com/in/andrew-lal-99287320b/)  

---

## License  
This project is for educational and academic demonstration purposes as part of university coursework.
