/** 1. BASIC DATA EXPLORATION & DATA CLEANING/VALIDATION. **/
/* Adapted from BankCustomerData_EDA-StatisticalAnalysis_SAS-Studio.sas */

/*
Using PROC FORMAT AND FREQ to find out which variables have missing data.
(I did not use PROC MEAN because it can only be use for num variables.)
*/

PROC CONTENTS DATA = &library..&filename;
RUN;


PROC FORMAT;
	VALUE $missing_char
		' ' = 'Missing'
		other = 'Present';

	VALUE missing_num
		. = 'Missing'
		other = 'Present';
RUN;


TITLE 'Listing of Present and Missing Data for Each Variable';
PROC FREQ DATA = &library..&filename;
	TABLES _all_ / missing;
	FORMAT _character_ $missing_char. _numeric_ missing_num.;
RUN;
TITLE;


options nolabel;
PROC MEANS DATA = &library..&filename N NMISS MIN MAX MEAN;
RUN;
