%include "/home/u64620538/Immigration/programs/setup.sas";

proc surveyfreq data=proj.imm_clean;
	weight weight_w86;
	tables f_cregion*(origin7 gen f_CITIZEN Age income5 Reltrad f_gender f_EDUCCAT) / row cl;
	ods output crosstabs=_profile;
run;

data reg_profile;                                   /* changed: div_ -> reg_ */
   set _profile(keep= Table F_F_CREGION F_origin7 F_gen F_F_CITIZEN F_Age F_income5 F_Reltrad F_F_GENDER F_F_EDUCCAT Frequency RowPercent RowStdErr RowLowerCL RowUpperCL);                         /* added RowStdErr */
   variable = scan(Table, -1, ' ');
   category = coalescec(F_origin7, F_gen, F_F_CITIZEN, F_Age, F_income5, F_Reltrad, F_F_GENDER, F_F_EDUCCAT);   /* changed */
   if F_F_CREGION = "Total" or category = "Total" then delete;
   low_n = (Frequency < 30);
   rename F_F_CREGION = region
          Frequency   = n
          RowPercent  = pct
          RowStdErr   = se
          RowLowerCL  = lcl
          RowUpperCL  = ucl;
   drop Table F_origin7 F_gen F_F_CITIZEN F_Age F_income5 F_Reltrad F_F_GENDER F_F_EDUCCAT;   /* changed */
run;

proc export data=reg_profile
   outfile="&root/Output/reg_profile.csv"
   dbms=csv
   replace;
run;