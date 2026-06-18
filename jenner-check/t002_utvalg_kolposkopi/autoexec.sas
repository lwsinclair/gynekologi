options obs=100;

/* Bundle setup: NPR-style cohort exercising the kolposkopi() classifier
   from Utvalg/kolposkopi.sas. That macro reads three parallel code arrays:
     diagnose  -> Hdiag/Bdiag/Tdiag (N87/D06/C53 = cervical dysplasia/cancer)
     prosedyre -> NC*  (XLE00/LXE00 colposcopy, LDA* biopsy)
     takst     -> Normaltariff* (208 colposcopy, 212a biopsy, contract specialist)
   plus fag_skde/avtspes to flag contract-specialist contacts. */
data pasienter;
  length Hdiag1 Hdiag2 Bdiag1 Tdiag1 NC1 NC2 Normaltariff1 Normaltariff2 $8;
  input pasient Hdiag1 $ Hdiag2 $ Bdiag1 $ Tdiag1 $ NC1 $ NC2 $
        Normaltariff1 $ Normaltariff2 $ fag_skde avtspes;
  datalines;
1 N871 .    .    .    LXE00 LDA10 .    .    1 0
2 D060 .    .    .    XLE00 .     .    .    1 0
3 C531 .    .    .    .     .     208  212a 4 1
4 N879 .    .    .    .     .     208  .    4 1
5 N390 .    .    .    .     .     .    .    1 0
6 D069 N879 .    .    LDA20 .     .    .    1 0
7 C530 .    .    .    LXE00 LDA96 .    .    1 0
8 N871 .    .    .    .     .     .    212a 4 1
;
run;
