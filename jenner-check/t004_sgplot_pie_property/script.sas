/* Adapted from BankCustomerData_EDA-StatisticalAnalysis_SAS-Studio.sas */

*Pie Chart;
*Figure 3. Percentage of customers who own property by gender.;
proc template;
	define statgraph SASStudio.Pie;
		begingraph;
		layout region;
		piechart category=GENDER / group=OWNPROPERTY groupgap=2%
			datalabellocation=inside;
		endlayout;
		endgraph;
	end;
run;

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgrender template=SASStudio.Pie data=&library..&filename;
run;

ods graphics / reset;
