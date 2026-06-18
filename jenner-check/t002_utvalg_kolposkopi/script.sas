/* kolposkopi() classifier macro, verbatim from Utvalg/kolposkopi.sas.
   Classifies cervical colposcopy / biopsy contacts across three code
   sources (diagnosis, hospital procedure, contract-specialist tariff)
   and splits the colposcopy-with-biopsy vs colposcopy-only vs biopsy-only
   pathways, then attaches the underlying cervical diagnosis severity. */
%macro kolposkopi(datasett =);

data &datasett;
set &datasett;

array diagnose {*} Hdiag: Bdiag: Tdiag:;
	do i=1 to dim(diagnose);
		if substr(diagnose{i},1,3) in ('N87','D06')  then cervix_preinv_dysplasi_d=1;
		if substr(diagnose{i},1,3) in ('C53')  then cervix_kreft_d=1;
	end;


array Prosedyre {*} NC:;
    do i=1 to dim(prosedyre);

	if substr(prosedyre{i},1,5) in ('XLE00') then kolposkopi_p=1; /*Kolposkopi - FOR 2016*/
	if substr(prosedyre{i},1,5) in ('LXE00') then kolposkopi_p=1;/*Kolposkopi - FRA 2016*/
	if substr(prosedyre{i},1,5) in ('LDA10','LDA20','LDA96') then cervix_biopsi_p=1;

end;

array takst {*} Normaltariff:;
	do i = 1 to dim(takst);

		if substr(takst{i},1,3) in ('208') then kolposkopi_p=1;/* Kolposkopi */
		if substr(takst{i},1,4) in ('212a') then cervix_biopsi_p=1;

end;

/*Tredeling: Kolposkopi MED biopsi, bare kolposkopi og bare biopsi*/
if kolposkopi_p=1 then do;
	if cervix_biopsi_p=1 then kolp_biop_p=1;
	if cervix_biopsi_p ne 1 then kolp_p=1;
end;

if kolposkopi_p ne 1 then do;
	if cervix_biopsi_p=1 then biop_p=1;
end;

if cervix_biopsi_p=1 then
	do;
	if cervix_kreft_d=1 then cervix_C_dp=1;
	else if cervix_preinv_dysplasi_d=1 then cervix_DN_dp=1;
	else cervix_U_dp=1;
	end;

if kolposkopi_p=1 or cervix_biopsi_p=1 then kolpORbiop_p=1;

if fag_skde=4 and avtspes=1 then kontakt_avtspes=1;


run;


%mend kolposkopi;

/* Caller: classify the bundled cohort and summarise the pathway split. */
%kolposkopi(datasett = pasienter);

proc freq data=pasienter;
  tables kolp_biop_p kolp_p biop_p kontakt_avtspes / missing;
  tables cervix_C_dp cervix_DN_dp cervix_U_dp / missing;
run;

proc print data=pasienter;
  var pasient kolposkopi_p cervix_biopsi_p kolp_biop_p kolp_p biop_p
      cervix_C_dp cervix_DN_dp cervix_U_dp kontakt_avtspes;
run;
