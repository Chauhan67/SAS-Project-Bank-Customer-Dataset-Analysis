/** 2. DESCRIPTIVE ANALYSIS. **/
/* Adapted from BankCustomerData_EDA-StatisticalAnalysis_SAS-Studio.sas */

*Figure 1. Descriptive Statistics for assignment data.;
proc means data=&library..&filename chartype n nmiss min max mode median mean std vardef=df;
	var CHILDRENCOUNT INCOMETOTAL FAMSIZE;
run;
