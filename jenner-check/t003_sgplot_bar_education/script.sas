/* Adapted from BankCustomerData_EDA-StatisticalAnalysis_SAS-Studio.sas */

*Bar Chart1;
*Figure 2. Frequency of customer's education level by gender.;
ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=&library..&filename;
	vbar GENDER / group=EDUCATIONLEVEL groupdisplay=cluster;
	yaxis grid;
run;

ods graphics / reset;
