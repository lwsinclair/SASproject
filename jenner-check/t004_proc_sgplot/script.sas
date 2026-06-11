/* PROC SGPLOT — line graphs from Project.sas queries 11 and 15 */

/* Build Q13: customers per credit card product (inline data) */
data ca_raw;
input customer $ credit_card_product $;
datalines;
A1 Gold
A2 Platinum
A3 Silver
A4 Gold
A5 Silver
A6 Silver
A7 Platinum
A8 Gold
A9 Gold
A10 Platinum
A11 Gold
A12 Silver
A13 Platinum
A14 Gold
A15 Silver
A16 Platinum
A17 Gold
A18 Silver
;
run;

proc sql;
create table Q13 as
select CREDIT_CARD_PRODUCT, count(customer) as count
from ca_raw
group by CREDIT_CARD_PRODUCT;
quit;

/*11. Line graph: customers per credit card product type*/
PROC SGPLOT DATA = Q13;
SERIES X = CREDIT_CARD_PRODUCT Y = count /
  LEGENDLABEL = 'Credit card vs total number of customers'
  MARKERS
  LINEATTRS = (THICKNESS = 2);
XAXIS TYPE = DISCRETE GRID;
YAXIS LABEL = 'Number of customers' GRID VALUES = (1 TO 10 BY 1);
TITLE 'Product type analysis';
RUN;

/* Build ko: distinct spend types with customer count */
data spend;
input customer $ type $;
datalines;
A1 Food
A2 Food
A3 Travel
A4 Entertainment
A5 Travel
A6 Food
A7 Entertainment
A8 Travel
A9 Food
A10 Entertainment
A11 Food
A12 Travel
A13 Entertainment
A14 Food
A15 Travel
;
run;

proc sql;
create table ko as
select distinct type, count(customer) as customer_count
from spend
group by type;
quit;

/*15. Line graph: customer count by spend type*/
PROC SGPLOT DATA = ko;
SERIES X = TYPE Y = customer_count /
  LEGENDLABEL = 'Customer wise type analysis'
  MARKERS
  LINEATTRS = (THICKNESS = 2);
XAXIS TYPE = DISCRETE GRID;
YAXIS LABEL = 'Number of customers' GRID VALUES = (1 TO 10 BY 1);
TITLE 'Spend type analysis';
RUN;
