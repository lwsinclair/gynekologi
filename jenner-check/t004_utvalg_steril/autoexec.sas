options obs=100;

/* Bundle setup: NPR-style cohort for the Steril() classifier from
   Utvalg/steril.sas. The macro flags sterilisation procedures (LGA*),
   splits them by approach (LGA*1/2 = "ia", LGA00/10/20/96 = "a"),
   detects caesarean section (MCA*) and birth (Z37 diagnosis), then
   derives whether sterilisation occurred together with a caesarean. */
data pasienter;
  length Hdiag1 Hdiag2 Bdiag1 Tdiag1 NC1 NC2 $6;
  input pasient Hdiag1 $ Hdiag2 $ Bdiag1 $ Tdiag1 $ NC1 $ NC2 $;
  datalines;
1 Z370 .    .    .    LGA11 .
2 Z370 .    .    .    LGA00 MCA10
3 O800 .    .    .    LGA21 MCA00
4 Z372 .    .    .    LGA98 .
5 Z370 .    .    .    MCA10 .
6 O800 .    .    .    LGA10 .
7 Z371 .    .    .    LGA22 MAC00
8 K590 .    .    .    .     .
;
run;
