/* Simulated loan applicants with the variable names from your TRAINING_DS.
   100 rows, so it runs as is on the free tier. LOAN_DURATION takes the
   repayment periods in months, and approval is highest around 180 months. */
data work.training_ds;
  length LOAN_APPROVAL_STATUS $1;
  array months{6}  _temporary_ (60 120 180 240 360 480);
  array nobs{6} _temporary_ (17 17 16 17 17 16);
  array nyes{6} _temporary_ (4 9 14 9 4 2);
  do k = 1 to 6;
    do j = 1 to nobs{k};
      LOAN_DURATION = months{k};
      if j <= nyes{k} then LOAN_APPROVAL_STATUS = 'Y';
      else LOAN_APPROVAL_STATUS = 'N';
      LOAN_HISTORY = mod(j + k, 2);
      output;
    end;
  end;
  drop k j;
run;

title 'As written: LOAN_DURATION is not in CLASS, so it is fitted as one straight line';
proc logistic data=work.training_ds;
  class LOAN_HISTORY;
  model LOAN_APPROVAL_STATUS = LOAN_HISTORY LOAN_DURATION;
run;

title 'With LOAN_DURATION in CLASS: one effect per repayment period';
proc logistic data=work.training_ds;
  class LOAN_HISTORY LOAN_DURATION;
  model LOAN_APPROVAL_STATUS = LOAN_HISTORY LOAN_DURATION;
run;
