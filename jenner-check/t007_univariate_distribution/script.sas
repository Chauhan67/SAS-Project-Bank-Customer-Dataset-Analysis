/** 4. Nonparametric One-Way ANOVA: Distribution Examination **/
/* Adapted from BankCustomerData_EDA-StatisticalAnalysis_SAS-Studio.sas */

*First Distribution Examination;
/*
	HOUSINGTYPE = Categorical variable
	INCOMETOTAL = Dependent variable
*/
title 'First Nonparametric One-way ANOVA Distribution Examination';
ods graphics on;
proc univariate data=&library..&filename normal;
	class HOUSINGTYPE;
	var INCOMETOTAL;
	histogram INCOMETOTAL;
	qqplot INCOMETOTAL;
	inset mean std skewness kurtosis normaltest probn;
run;
title;
