/* SQL analysis queries from Project.sas — spend and repayment analytics */

/* Build spend dataset inline — modelled on spend sheet from Data.xls */
data spend;
input customer $ Month : date9. amount type $ limit;
format Month monyy7.;
datalines;
A1 01JAN14 43000 Food 500000
A1 01FEB14 15000 Travel 500000
A2 01JAN14 92000 Food 400000
A2 01FEB14 28000 Entertainment 400000
A3 01JAN14 11000 Travel 350000
A3 01MAR14 55000 Food 350000
A4 01JAN14 75000 Entertainment 450000
A4 01FEB14 33000 Food 450000
A5 01JAN14 62000 Travel 300000
A5 01MAR14 44000 Entertainment 300000
A6 01JAN14 21000 Food 250000
A6 01FEB14 88000 Travel 250000
A7 01JAN14 37000 Entertainment 600000
A7 01FEB14 19000 Food 600000
A8 01JAN14 54000 Travel 550000
A8 01MAR14 71000 Food 550000
A9 01JAN14 48000 Entertainment 480000
A9 01FEB14 23000 Travel 480000
A10 01JAN14 66000 Food 520000
A10 01MAR14 39000 Entertainment 520000
;
run;

/* Build customer_acquisition dataset inline — modelled on customer acquisition sheet */
data customer_acquisition;
input customer $ credit_card_product $ limit;
datalines;
A1 Gold 500000
A2 Platinum 400000
A3 Silver 350000
A4 Gold 450000
A5 Silver 300000
A6 Silver 250000
A7 Platinum 600000
A8 Gold 550000
A9 Gold 480000
A10 Platinum 520000
;
run;

/* Derive month variable for grouping */
data spend_mon;
set spend;
mon = month(Month);
run;

/*1. Monthly spend for each customer */
proc sql;
select customer, mon, sum(amount) as total_spend
from spend_mon
group by customer, mon;
quit;

/*3. Category wise customer spending*/
proc sql;
select type, sum(amount) as sum from spend group by type;
quit;

/*4. Highest spending customers*/
proc sql;
select customer, sum(amount) as total_spend
from spend
group by customer
order by calculated total_spend desc;
quit;

/*12. Highest and lowest five customers depending upon total spend*/
proc sql;
create table go as
select ca.customer,
       ca.credit_card_product,
       sum(sp.amount) as total_spend
from customer_acquisition ca
full join spend sp on ca.customer = sp.customer
group by ca.customer, ca.credit_card_product;
quit;

title 'Highest and lowest five customers depending upon their total spend';
ods select extremeobs;
proc univariate data=go;
var total_spend;
id customer;
run;
