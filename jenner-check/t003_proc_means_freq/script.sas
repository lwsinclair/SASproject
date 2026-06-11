/* PROC FORMAT, PROC FREQ cross-tab, and PROC MEANS from Project.sas */

/* Customer details inline — from Customer Details.txt */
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

/* Build spend data inline */
data spend;
input customer $ type $ amount;
datalines;
A1 Food 43000
A1 Travel 15000
A2 Food 92000
A2 Entertainment 28000
A3 Travel 11000
A3 Food 55000
A4 Entertainment 75000
A4 Food 33000
A5 Travel 62000
A5 Entertainment 44000
A6 Food 21000
A6 Travel 88000
A7 Entertainment 37000
A7 Food 19000
A8 Travel 54000
A8 Food 71000
A9 Entertainment 48000
A9 Travel 23000
A10 Food 66000
A10 Entertainment 39000
;
run;

/*6. Cross tabulation of gender and age using formats */
proc format lib=work;
value $genderfmt
'M'="Male"
'F'="Female";

value agefmt
0-<30 = "Young"
30-<60 = "Mid age"
60-high = "Old";
run;

proc freq data=customer_details;
tables gender*Age;
format gender $genderfmt. Age agefmt.;
title "Gender by Age Group cross-tabulation";
run;

/*9. Product type wise mean spend amount */
proc means data=spend mean noprint nway;
var amount;
class type;
output out=amount_mean;
run;

proc print data=amount_mean;
title "Mean spend amount by product type";
run;
