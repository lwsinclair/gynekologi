options obs=100;

/* Bundle setup: NPR-style cohort for the myom() classifier from
   Utvalg/myom.sas. D25 = uterine fibroid diagnosis. The procedure array
   (NC*) routes contacts to myomectomy vs hysterectomy and to the surgical
   approach open / laparoscopic / vaginal via the else-if cascade. */
data pasienter;
  length Hdiag1 Hdiag2 Bdiag1 Tdiag1 NC1 NC2 $6;
  input pasient Hdiag1 $ Hdiag2 $ Bdiag1 $ Tdiag1 $ NC1 $ NC2 $;
  datalines;
1 D250 .    .    .    LCC00 .
2 D259 .    .    .    LCD01 .
3 D251 .    .    .    LCC05 .
4 D250 .    .    .    LCB11 .
5 N390 .    .    .    LCC00 .
6 D252 N819 .    .    LCD30 .
7 D250 .    .    .    LCB20 .
8 D259 .    .    .    .     .
;
run;
