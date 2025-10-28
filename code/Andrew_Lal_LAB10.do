* Load data
use "C:\path\to\your\Andrew_Lal_Phase02.dta", clear

* Generate dummy variable for high income
summarize Household_Income
gen HighIncome = (Household_Income > r(mean))

* Question 1
regress Median_Rent HighIncome

* Question 2
regress Median_Rent HighIncome Household_Income

* Question 3
gen HighIncome_HouseholdIncome = HighIncome * Household_Income
regress Median_Rent HighIncome Household_Income HighIncome_HouseholdIncome