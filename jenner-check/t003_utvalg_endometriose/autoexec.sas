options obs=100;

/* Bundle setup: NPR-style cohort for the endometriose() classifier from
   Utvalg/endometriose.sas. N80 = endometriosis diagnosis. The procedure
   array (NC*) routes each contact to hysterectomy vs other surgery AND to
   surgical access: open (LxC00/L.10/...), laparoscopic (codes ending 01/11/21),
   vaginal (LAF20/LAF30/LCD10/...). */
data pasienter;
  length Hdiag1 Hdiag2 Bdiag1 Tdiag1 NC1 NC2 $6;
  input pasient Hdiag1 $ Hdiag2 $ Bdiag1 $ Tdiag1 $ NC1 $ NC2 $;
  datalines;
1 N801 .    .    .    LCD01 .
2 N809 .    .    .    LAC10 .
3 N803 N390 .    .    LAF20 .
4 N801 .    .    .    JAA11 .
5 K590 .    .    .    LAC00 .
6 N808 .    .    .    LCD30 .
7 N801 .    D250 .    LAF11 .
8 N809 .    .    .    .     .
;
run;
