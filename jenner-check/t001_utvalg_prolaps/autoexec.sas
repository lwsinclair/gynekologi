options obs=100;

/* Bundle setup: build a small NPR-style cohort that exercises the
   Prolaps() classifier from Utvalg/prolaps.sas. The macro reads
   diagnosis columns (Hdiag/Bdiag/Tdiag) and procedure columns (NC1-NC3).
   N81 = genital prolapse diagnosis; LEF* = the prolapse repair procedures. */
data pasienter;
  length Hdiag1 Hdiag2 Bdiag1 Tdiag1 NC1 NC2 NC3 $6;
  input pasient Hdiag1 $ Hdiag2 $ Bdiag1 $ Tdiag1 $ NC1 $ NC2 $ NC3 $;
  datalines;
1 N811 .    .    .    LEF13 .     .
2 N814 N819 .    .    LEF00 LEF40 .
3 N390 .    .    .    LEF50 .     .
4 N819 .    D250 .    .     .     .
5 N811 .    .    N819 LEF96 .     .
6 K590 .    .    .    .     .     .
7 N812 N390 .    .    LEF20 LEF23 .
8 N819 .    .    .    LEF97 .     .
;
run;
