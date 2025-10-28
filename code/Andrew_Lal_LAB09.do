clear all
cd "C:\Users\Andrew\Downloads"
import excel "Andrew_Lal_Phase02.xlsx", firstrow clear

* Drop 2020 since it has missing values
drop if Year == 2020

* Generate Population Growth (%)
sort Year
gen Pop_Growth = (Population - Population[_n-1]) / Population[_n-1] * 100
drop if missing(Pop_Growth)

* Multiple Regression
regress Median_Rent Household_Income Pop_Growth Mortgage_Rate Construction_Cost_Index

* Correlation Matrix
pwcorr Household_Income Pop_Growth Mortgage_Rate Construction_Cost_Index, sig star(0.05)

* Auxiliary Regressions
regress Household_Income Pop_Growth Mortgage_Rate Construction_Cost_Index
regress Pop_Growth Household_Income Mortgage_Rate Construction_Cost_Index
regress Mortgage_Rate Household_Income Pop_Growth Construction_Cost_Index
regress Construction_Cost_Index Household_Income Pop_Growth Mortgage_Rate

* Variance Inflation Factors
regress Median_Rent Household_Income Pop_Growth Mortgage_Rate Construction_Cost_Index
estat vif