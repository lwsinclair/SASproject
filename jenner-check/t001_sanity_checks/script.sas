/* Sanity checks from Project.sas — Customer Details validation */

/* Customer details inline — derived from Customer Details.txt */
data customer_details;
input Customer $ Age City $ Email $ Gender $ Mobile_number;
datalines;
A1 34 BANGALORE eddie@yahoomail.com M 9045258449
A2 78 CALCUTTA rose@hotmail.com F 8834789103
A3 37 COCHIN amy@yahoomail.com F 9557690013
A4 12 BOMBAY clarence@gmail.com M 9394398429
A5 37 BANGALORE johnny@hotmail.com F 9976623538
A6 21 DELHI clifford@yahoomail.com M 9591889392
A7 59 COCHIN kathleen@hotmail.com F 9790455985
A8 33 PATNA carol@gmail.com F 9400471658
A9 33 CHENNAI teresa@hotmail.com F 8813425988
A10 17 CALCUTTA ann@hotmail.com M 9506618471
A11 61 COCHIN gloria@yahoomail.com F 8868782850
A12 19 BOMBAY troy@yahoomail.com M 9197303171
A13 40 BANGALORE debra@yahoomail.com F 9586531200
A14 5 BANGALORE greg@hotmail.com M 9415221034
A15 59 CALCUTTA katherine@yahoomail.com F 9470251219
A16 14 COCHIN sean@yahoomail.com F 8937472140
A17 19 BOMBAY miguel@gmail.com M 8883936622
A18 69 BANGALORE judy@hotmail.com F 9252952579
A19 3 BANGALORE tim@yahoomail.com M 9367894695
A20 24 CALCUTTA andrea@yahoomail.com M 9467152868
A21 34 COCHIN frederick@hotmail.com M 9889212726
A22 56 BOMBAY kathryn@hotmail.com F 9107663641
A23 38 BANGALORE derek@hotmail.com M 9620684538
A24 22 DELHI wanda@yahoomail.com F 8894834459
A25 32 COCHIN judy@hotmail.com M 8857290019
A26 78 PATNA evelyn@yahoomail.com F 8993254026
A27 25 CHENNAI bonnie@yahoomail.com F 9987552390
A28 0 TRIVANDRUM pamela@yahoomail.com F 9400916962
A29 30 CALCUTTA marie@hotmail.com F 9936858051
A30 51 BANGALORE theresa@hotmail.com M 9168629885
;
run;

/* Repayment data inline — derived from Repayment.csv */
data repayment;
input Customer $ Paid_Amount Bill_generation_date : date9.
      Due_date : date9. Pay_date : date9. Payment_Channel $40.;
format Bill_generation_date Due_date Pay_date date9.;
datalines;
A1 43132 25JAN2014 09FEB2014 12JAN2014 Prepaid_card
A1 190 25JAN2014 09FEB2014 03JAN2014 Credit_card
A2 22 25JAN2014 09FEB2014 15JAN2014 Prepaid_card
A3 284466 25JAN2014 09FEB2014 25JAN2014 Credit_card
A4 233243 25JAN2015 09FEB2015 17JAN2015 Credit_card
A5 110318 25FEB2015 12MAR2015 23FEB2015 Mobile_billing
A6 270782 25FEB2015 12MAR2015 01FEB2015 Debit_card
A7 314629 25FEB2014 12MAR2014 05FEB2014 Mobile_billing
A8 3708 25FEB2015 12MAR2015 28FEB2015 Paytm
A9 20134 25FEB2015 12MAR2015 16FEB2015 Paytm
A10 434692 25FEB2015 12MAR2015 23FEB2015 Mobile_billing
A11 113128 25FEB2015 12MAR2015 03FEB2015 Credit_card
A12 146139 25FEB2016 11MAR2016 04FEB2016 Mobile_billing
A13 2640 25MAR2016 09APR2016 25MAR2016 Credit_card
A14 379839 25MAR2016 09APR2016 31MAR2016 Debit_card
A15 84096 25MAR2016 09APR2016 23MAR2016 Mobile_billing
A16 168532 25MAR2014 09APR2014 19MAR2014 Credit_card
A17 262325 25MAR2016 09APR2016 05MAR2016 Mobile_billing
A18 3656 25APR2015 10MAY2015 04APR2015 Credit_card
A19 4837 25APR2016 10MAY2016 30APR2016 Mobile_billing
A20 238012 25APR2014 10MAY2014 25APR2014 Credit_card
;
run;

/*Sanity check 1 — valid email (contains @ and .)*/
data sanity_email_check;
set customer_details;
where index(Email,"@") gt 0 and index(Email,".") gt 0;
run;

/*Sanity check 2 — 10-digit mobile number*/
data sanity_mobile_check;
set sanity_email_check;
if length(put(Mobile_number,10.))= 10;
run;

/*Sanity check 3 — age > 18*/
data final_customer_details;
set sanity_mobile_check;
if Age > 18;
run;

/*Sanity check 5 — non-blank customer*/
data sanity_check5;
set repayment;
if Customer not in (" " ,"");
run;

/* Sort customer_details by email */
proc sort data=customer_details out=sorted_by_email;
by Email;
run;

/* Print summaries */
proc print data=final_customer_details(obs=5);
title "Customers passing all sanity checks (first 5)";
run;

/* Count how many customers passed all checks */
proc sql;
select count(*) as valid_customers from final_customer_details;
quit;

/* Payment channel frequency */
proc freq data=sanity_check5;
tables Payment_Channel / nocum;
title "Repayment channel distribution";
run;
