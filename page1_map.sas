%include "/home/u64620538/Immigration/programs/setup.sas";

proc surveyfreq data=proj.imm_clean;
	weight weight_w86;
	tables f_cdivision/ cl;
	ods output oneway=_share;
run;

data div_share;
	set _share(keep=F_F_CDIVISION F_CDIVISION FREQUENCY PERCENT LOWERCL UPPERCL);
	if missing(f_cdivision) then delete;
	low_n = (frequency < 100);
	rename f_f_CDivision = Division
			Frequency = n
			percent = pct
			lowercl = lcl
			uppercl = ucl;
	drop f_cdivision;
run;

proc print data=div_share; run;

proc export data=div_share
	outfile="&root/Output/div_share.csv"
	dbms=csv
	replace;
run;