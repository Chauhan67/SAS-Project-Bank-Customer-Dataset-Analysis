/** 4. Nonparametric One-Way ANOVA **/
/* Adapted from BankCustomerData_EDA-StatisticalAnalysis_SAS-Studio.sas */

*First Nonparametric One-way ANOVA;
/*
	HOUSINGTYPE = Categorical variable
	INCOMETOTAL = Dependent variable
*/
*First Kruskal-Wallis Test;
title 'First Nonparametric One-way ANOVA Kruskal-Wallis Test';
ods noproctitle;
proc npar1way data=&library..&filename wilcoxon median plots(only)=(wilcoxonboxplot medianplot);
	class HOUSINGTYPE;
	var INCOMETOTAL;
run;
title;
