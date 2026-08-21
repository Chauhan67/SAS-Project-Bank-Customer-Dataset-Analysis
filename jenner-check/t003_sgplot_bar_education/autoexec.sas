/* cap input rows for the captured run */
options obs=100;

/* Bundled sample of the repo's own DataofBankCustomer.csv (90 stratified rows,
   covering every HOUSINGTYPE/EDUCATIONLEVEL/GENDER level) inlined via DATALINES
   in place of the original hardcoded SAS Studio path:
     libname ASINCW20 '/home/u42888972/BSBA Sem 6 Applied Statistics/AS Indi Assignment';
     FILENAME REFFILE '.../assignment-individual-data.csv';
     PROC IMPORT DATAFILE=REFFILE DBMS=CSV OUT=ASINCW20.ASINDT20; GETNAMES=YES; RUN;
*/
data WORK.ASINDT20;
	infile datalines dlm='|' missover dsd;
	length CREDITSTATUS $1 GENDER $1 OWNCAR $1 OWNPROPERTY $1 INCOMETYPE $20
		EDUCATIONLEVEL $29 MARITALSTATUS $20 HOUSINGTYPE $19 MOBILE $1 EMAIL $1
		OCCUPATION $21;
	input ID CREDITSTATUS $ AGE GENDER $ CAMPAIGN OWNCAR $ OWNPROPERTY $
		CHILDRENCOUNT FAMSIZE INCOMETOTAL INCOMETYPE $ EDUCATIONLEVEL $
		MARITALSTATUS $ HOUSINGTYPE $ MOBILE $ EMAIL $ OCCUPATION $;
	datalines;
5090983|C|30|F|1|N|N|0|1|180000|Working|Secondary / secondary special|Separated|House / apartment|Y|N|Cooking staff
5111100|C|26|F|5|Y|Y|2|4|67500|Working|Higher education|Married|Municipal apartment|Y|N|Secretaries
5116672|0|54|F|0|N|Y|2|4|76500|Commercial associate|Secondary / secondary special|Married|Municipal apartment|Y|N|Sales staff
5036721|0|50|F|1|N|Y|0|2|67500|State servant|Secondary / secondary special|Married|Municipal apartment|Y|N|Core staff
5095416|X|64|F|0|N|N|0|1|90000|Working|Secondary / secondary special|Single / not married|With parents|Y|N|Sales staff
5088888|C|24|F|53|N|Y|0|1|171000|Working|Secondary / secondary special|Single / not married|Rented apartment|Y|N|Laborers
5142713|C|43|F|1|N|N|0|1|202500|Working|Secondary / secondary special|Single / not married|House / apartment|Y|N|Medicine staff
5114599|C|51|F|1|N|Y|1|2|180000|Commercial associate|Higher education|Separated|House / apartment|Y|Y|Managers
5041509|X|31|M|0|N|Y|1|3|292500|Working|Higher education|Married|Co-op apartment|Y|N|Managers
5024265|0|30|F|3|Y|N|0|2|202500|Commercial associate|Secondary / secondary special|Married|Municipal apartment|Y|N|Accountants
5079088|C|28|M|4|N|N|1|3|162000|Working|Higher education|Married|Municipal apartment|Y|N|
5116226|C|37|M|1|Y|Y|0|2|238500|Pensioner|Secondary / secondary special|Married|Office apartment|Y|N|
5024804|C|34|M|2|N|N|1|2|112500|Working|Secondary / secondary special|Separated|With parents|Y|N|Laborers
5125561|0|42|F|5|N|N|3|5|135000|Commercial associate|Secondary / secondary special|Married|Office apartment|Y|N|Core staff
5095905|C|49|F|0|N|N|0|1|135000|State servant|Secondary / secondary special|Single / not married|House / apartment|Y|N|Core staff
5023858|C|39|F|1|Y|Y|0|2|450000|State servant|Higher education|Married|House / apartment|Y|N|
5135446|C|31|F|3|N|Y|1|3|225000|Working|Secondary / secondary special|Married|With parents|Y|N|Cleaning staff
5078965|0|31|F|1|N|Y|0|1|157500|Commercial associate|Secondary / secondary special|Separated|House / apartment|Y|N|Sales staff
5024658|0|51|F|2|N|Y|0|1|135000|Working|Higher education|Single / not married|House / apartment|Y|N|
5117274|C|61|M|5|Y|Y|1|3|180000|Working|Higher education|Married|House / apartment|Y|N|Managers
5045652|C|33|F|1|Y|Y|0|2|157500|Working|Secondary / secondary special|Married|House / apartment|Y|N|
5091312|X|42|F|1|N|Y|1|3|270000|Working|Secondary / secondary special|Civil marriage|Municipal apartment|Y|N|Sales staff
5069433|0|34|M|3|Y|Y|0|2|202500|Working|Secondary / secondary special|Married|Municipal apartment|Y|N|Sales staff
5021354|0|27|F|0|N|Y|2|4|67500|State servant|Incomplete higher|Married|With parents|Y|N|Core staff
5067614|C|40|M|1|Y|Y|1|3|225000|State servant|Higher education|Married|House / apartment|Y|N|
5032287|C|33|F|0|N|Y|0|2|157500|State servant|Secondary / secondary special|Married|House / apartment|Y|N|
5105112|X|32|M|2|Y|N|1|3|135000|Working|Secondary / secondary special|Married|House / apartment|Y|N|Laborers
5117650|0|34|M|1|N|N|1|3|135000|Working|Secondary / secondary special|Married|House / apartment|Y|N|Security staff
5142584|0|55|M|1|Y|Y|0|2|301500|Working|Secondary / secondary special|Married|Rented apartment|Y|N|Laborers
5069006|0|45|M|4|Y|Y|0|2|337500|Working|Higher education|Married|With parents|Y|N|Laborers
5058360|C|43|M|0|Y|N|0|1|540000|Commercial associate|Secondary / secondary special|Single / not married|Rented apartment|Y|N|Sales staff
5058443|X|33|F|6|Y|Y|3|4|90000|Pensioner|Secondary / secondary special|Single / not married|Co-op apartment|Y|N|
5054029|0|45|F|0|N|N|0|2|202500|Working|Secondary / secondary special|Married|Office apartment|Y|N|Cleaning staff
5066707|X|34|M|1|Y|N|0|1|180000|Commercial associate|Secondary / secondary special|Single / not married|Office apartment|Y|N|Drivers
5139653|X|31|F|0|N|Y|0|2|121500|Commercial associate|Secondary / secondary special|Married|Co-op apartment|Y|N|Sales staff
5125949|C|31|F|12|N|Y|0|2|135000|Working|Secondary / secondary special|Married|Rented apartment|Y|N|Laborers
5068030|0|32|F|0|N|N|0|2|135000|Commercial associate|Secondary / secondary special|Married|House / apartment|Y|N|Sales staff
5066496|C|41|F|0|N|N|1|3|112500|Working|Higher education|Civil marriage|With parents|Y|Y|Laborers
5096616|X|48|F|0|N|N|1|3|99000|Commercial associate|Secondary / secondary special|Married|With parents|Y|N|Medicine staff
5135403|C|48|F|2|N|N|0|2|126000|Working|Secondary / secondary special|Married|Municipal apartment|Y|N|
5142900|C|38|F|2|N|N|0|1|112500|Commercial associate|Higher education|Single / not married|With parents|Y|N|Laborers
5096834|0|33|M|0|Y|Y|0|2|112500|Working|Secondary / secondary special|Married|Rented apartment|Y|N|Drivers
5091064|X|57|F|7|N|Y|0|2|382500|Commercial associate|Incomplete higher|Married|Municipal apartment|Y|N|Accountants
5114014|C|54|M|0|Y|N|0|1|225000|Working|Secondary / secondary special|Single / not married|House / apartment|Y|N|Drivers
5046542|0|53|M|4|Y|Y|1|3|373500|State servant|Higher education|Married|Office apartment|Y|N|Core staff
5024188|C|41|F|1|N|Y|0|2|81000|Commercial associate|Secondary / secondary special|Married|House / apartment|Y|N|Sales staff
5115566|C|25|M|7|N|Y|0|2|126000|Pensioner|Secondary / secondary special|Married|Rented apartment|Y|N|
5051135|C|34|M|1|Y|N|0|2|315000|Working|Incomplete higher|Civil marriage|Office apartment|Y|N|
5008891|C|33|F|2|N|Y|0|1|297000|Commercial associate|Secondary / secondary special|Single / not married|Rented apartment|Y|N|Laborers
5050527|C|42|F|1|Y|N|0|2|135000|Working|Secondary / secondary special|Married|House / apartment|Y|N|Core staff
5028697|X|32|M|1|Y|N|1|3|270000|Working|Higher education|Married|Rented apartment|Y|N|Laborers
5096528|C|88|F|13|N|N|0|1|135000|Working|Secondary / secondary special|Widow|Co-op apartment|Y|N|Core staff
5028699|X|33|M|1|Y|N|1|3|270000|Working|Higher education|Married|Rented apartment|Y|N|Laborers
5062123|0|70|F|2|N|Y|0|1|157500|Commercial associate|Secondary / secondary special|Separated|With parents|Y|N|
5062689|X|36|M|0|Y|Y|0|2|247500|State servant|Secondary / secondary special|Married|Municipal apartment|Y|Y|High skill tech staff
5146472|C|36|F|6|Y|Y|0|2|180000|Commercial associate|Higher education|Civil marriage|House / apartment|Y|N|Sales staff
5126308|0|29|F|0|N|N|0|1|112500|Working|Higher education|Single / not married|Co-op apartment|Y|N|Core staff
5033926|C|35|M|0|Y|Y|1|3|144000|State servant|Secondary / secondary special|Married|Office apartment|Y|N|Managers
5143325|C|41|F|5|N|Y|0|2|135000|Commercial associate|Higher education|Civil marriage|House / apartment|Y|N|High skill tech staff
5126623|C|25|F|4|N|N|0|2|67500|State servant|Secondary / secondary special|Married|Co-op apartment|Y|N|High skill tech staff
5112995|0|44|F|6|N|Y|0|1|49500|Pensioner|Secondary / secondary special|Single / not married|Municipal apartment|Y|N|
5022277|C|34|F|31|N|N|0|1|166500|Working|Secondary / secondary special|Single / not married|Office apartment|Y|N|Core staff
5068216|C|51|F|2|N|N|0|2|166500|Working|Secondary / secondary special|Married|House / apartment|Y|N|
5118197|X|31|F|0|N|N|0|1|171000|Working|Secondary / secondary special|Separated|Office apartment|Y|N|Drivers
5009488|C|26|F|5|N|N|2|4|135000|Working|Secondary / secondary special|Married|House / apartment|Y|N|
5052582|0|43|M|1|N|N|1|3|135000|Working|Secondary / secondary special|Married|Office apartment|Y|N|Security staff
5078892|0|40|F|0|Y|Y|0|2|148500|Commercial associate|Secondary / secondary special|Married|Office apartment|Y|N|Core staff
5117524|X|48|F|1|N|N|1|2|144000|Working|Secondary / secondary special|Single / not married|Rented apartment|Y|N|High skill tech staff
5009180|C|93|M|8|Y|N|0|2|229500|Working|Incomplete higher|Married|Co-op apartment|Y|N|Laborers
5117313|5|55|F|2|N|Y|1|3|157500|Commercial associate|Secondary / secondary special|Married|House / apartment|Y|N|Laborers
5139649|X|43|F|2|N|Y|0|2|121500|Commercial associate|Secondary / secondary special|Married|Co-op apartment|Y|N|Sales staff
5114531|0|33|F|1|Y|Y|0|2|157500|Working|Higher education|Married|Co-op apartment|Y|N|Accountants
5028288|X|48|F|1|N|N|1|3|157500|Commercial associate|Incomplete higher|Married|With parents|Y|N|
5067309|C|76|F|0|N|Y|0|2|144000|Pensioner|Secondary / secondary special|Married|House / apartment|Y|N|
5041370|X|42|F|4|Y|Y|0|2|90000|Working|Higher education|Married|Co-op apartment|Y|N|
5132326|C|51|F|2|N|N|0|2|33300|Pensioner|Secondary / secondary special|Married|Office apartment|Y|N|
5054694|0|36|M|0|N|N|2|4|360000|Working|Higher education|Married|Rented apartment|Y|N|Core staff
5094944|X|47|F|2|Y|N|0|1|45000|Working|Secondary / secondary special|Single / not married|Rented apartment|Y|N|Sales staff
5062569|C|30|F|1|N|Y|0|2|135000|Pensioner|Secondary / secondary special|Married|House / apartment|Y|N|
5038810|C|48|M|3|Y|Y|0|2|180000|Commercial associate|Secondary / secondary special|Married|Municipal apartment|Y|N|Laborers
5096978|C|29|F|2|Y|N|0|1|180000|Working|Incomplete higher|Single / not married|With parents|Y|N|
5090766|C|25|F|2|N|Y|2|4|164250|Commercial associate|Secondary / secondary special|Married|House / apartment|Y|Y|Sales staff
5067103|0|34|F|2|N|N|0|1|180000|Commercial associate|Secondary / secondary special|Single / not married|Municipal apartment|Y|N|Sales staff
5009300|X|28|F|1|N|N|0|1|193500|Working|Secondary / secondary special|Single / not married|Municipal apartment|Y|N|Laborers
5139651|X|30|F|3|N|Y|0|2|121500|Commercial associate|Secondary / secondary special|Married|Co-op apartment|Y|N|Sales staff
5053623|C|26|F|1|N|Y|0|2|112500|Working|Secondary / secondary special|Married|Municipal apartment|Y|N|
5116749|0|34|M|3|N|N|1|2|238500|Commercial associate|Secondary / secondary special|Single / not married|Co-op apartment|Y|N|Security staff
5096742|X|31|M|0|Y|N|0|2|225000|State servant|Higher education|Married|Co-op apartment|Y|N|Managers
5089148|0|37|F|1|Y|N|0|2|202500|Commercial associate|Secondary / secondary special|Civil marriage|With parents|Y|N|
5056075|C|31|F|0|N|Y|0|2|247500|Working|Secondary / secondary special|Civil marriage|With parents|Y|N|
;
run;

%let library = WORK;
%let filename = ASINDT20;
