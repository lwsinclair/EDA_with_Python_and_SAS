options obs=100;

/* Create a mock dataset inline so the EDA script runs without an external file */
data df;
  input age salary department $ region $;
  datalines;
25 45000 Sales North
30 62000 HR East
22 38000 IT West
45 95000 Finance North
28 51000 Sales South
35 73000 IT East
40 88000 Finance West
27 47000 HR North
33 67000 IT South
50 105000 Finance East
24 42000 Sales West
29 55000 HR South
38 82000 IT North
43 91000 Finance South
26 49000 Sales East
31 64000 HR West
37 78000 IT North
48 99000 Finance West
23 41000 Sales South
36 75000 HR East
;
run;

/* 1. Printing Dataset */
proc print data = df (obs = 10);
run;

/* 2. Data Structure */
proc contents data = df;
run;

/* 3. Numeric Features Distribution */
proc means data = df N NMISS MIN P25 MEAN MEDIAN P75 P95 MAX;
var _NUMERIC_;
run;

/* 4. Categorical Features Distribution */
proc freq data = df;
tables department;
run;

/* 5. Fill Missing Numerics with Zero */
data df;
set df;

ARRAY MISSING_TO_ZERO _NUMERIC_;
DO OVER MISSING_TO_ZERO;
MISSING_TO_ZERO = SUM( MISSING_TO_ZERO , 0);
END;

run;

/* 6. Finding Correlation */
proc corr data=df;
var age salary;
run;

/* 7. Finding Skewness and Kurtosis */
proc means data = df skew kurt;
var age salary;
run;
