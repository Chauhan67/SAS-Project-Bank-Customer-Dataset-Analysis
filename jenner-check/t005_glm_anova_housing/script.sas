/** 3. Analysis of Variance (ANOVA) **/
/* Adapted from BankCustomerData_EDA-StatisticalAnalysis_SAS-Studio.sas */

*First Linear Models Task: One-way ANOVA;
/*
	HOUSINGTYPE = Categorical variable
	INCOMETOTAL = Dependent variable
*/
TITLE 'First One-Way ANOVA';
ods graphics on;
proc glm data = &library..&filename plots (maxpoints = none) plots = (residuals diagnostics);
	class HOUSINGTYPE;
	model INCOMETOTAL = HOUSINGTYPE;
	lsmeans HOUSINGTYPE / adjust=tukey pdiff alpha=.05;
	means HOUSINGTYPE / hovtest=levene;
run;
ods graphics off;
title;
