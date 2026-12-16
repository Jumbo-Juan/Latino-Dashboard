/*-----------------------------------------------------------
  clean.sas
  Purpose: Recode and clean Pew ATP W86 variables for all
           dashboard pages. Input: proj.w86. Output: proj.imm_clean.
-----------------------------------------------------------*/

%include "/home/u64620538/Immigration/programs/import.sas";
  	

PROC FORMAT library=proj;
  value educf 1 = "Less Than High school"
              2 = "High school Grad"
              3 = "Some College"
              4 = "College Grad+"
              . = "Missing";
              
  value femalef 1 = "Female"
  				0 = "Male"
  				. = "Missing";
  
  value republicanf 1 = "Republican/Republican Lean"
					0 = "Democrat/Democratic Lean"
					. = "Missing";
					
  value reltradf 1 = "Born Again Protestant"
  				 2 = "Other Protestant"
  				 3 = "Catholic"
  				 4 = "Unaffiliated"
  				 5 = "Other Faith"
  				 . = "Missing";
  				 
  value incomef 1 = "Less than $30,000"
  				2 = "$30,000 to less than $40,000"
  				3 = "$40,000 to less than $50,000"
  				4 = "$50,000 to less than $60,000"
  				5 = "$60,000 to less than $70,000"
  				6 = "$70,000 to less than $80,000"
  				7 = "$80,000 to less than $90,000"
  				8 = "$90,000 to less than $100,000"
  				9 = "$100,000 or more"
  				. = "Missing";
  				
  value importf 1 = "An Important Goal"
              	0 = "Not An Important Goal"
              	. = "Missing";
           
  value agef 1 = "18-29"
  			 2 = "30-49"
  			 3 = "50-64"
  			 4 = "65+"
  			 . = "Missing";
  			 
  value cbirthf 1 = "United States"  
  			  2 = "Mexico"
  			  3 = "Caribbean"
  			  4 = "Central America"
  			  5 = "Other Nations"
  			  . = "Missing";
  		
  value immf    1 = "Immigrant"
  				0 = "Non-Immigrant"
  				. = "Missing";
  				
  value presf   1 = "Positive Approval For Joe Biden"
  				0 = "Negative Approval for Joe Biden"
  				. = "Missing";
  				
  value racef   1 = "White"
  				2 = "Mixed Race"
  				3 = "Other Race"
  				. = "Missing";
  
  value genf 	1 = "1st Generation"
  				2 = "2nd Generation"
  				3 = "3rd Generation"
  				. = "Missing";
  				
  value skin2f  1 = "Darker Skin Tone"
  				0 = "Lighter Skin Tone"
  				. = "Missing";
  				
  value origin7f 1 = "Mexican"
  				 2 = "Puerto Rican"
  				 3 = "Cuban"
  				 4 = "Dominican"
  				 5 = "Central American"
  				 6 = "South American"
  				 7 = "Other Country"
  				 . = "Missing";
  				 
  value speak_sf 1 = "Speaks Spanish Well"
                 0 = "Speaks Spanish a Little/Not at All"
                 . = "Missing";

  value read_sf  1 = "Reads Spanish Well"
                 0 = "Reads Spanish a Little/Not at All"
                 . = "Missing";

  value speak_ef 1 = "Speaks English Well"
                 0 = "Speaks English a Little/Not at All"
                 . = "Missing";

  value read_ef  1 = "Reads English Well"
                 0 = "Reads English a Little/Not at All"
                 . = "Missing";
  				 
run;

/***********************************************************

Recoded Model Variables and Cleaned Pew Variables

***********************************************************/

DATA proj.imm_clean;
	set proj.w86;
	
	/*************
	Education
	*************/
	
	if      F_EDUCCAT = 1 then EDUC = 4;                      /* college grad+ */
  	else if F_EDUCCAT = 2 then EDUC = 3;                      /* some college */
 	else if F_EDUCCAT = 3 and F_EDUCCAT3 = 2 then EDUC = 2;   /* HS grad */
  	else if F_EDUCCAT = 3 and F_EDUCCAT3 = 3 then EDUC = 1;   /* less than HS */
  	else EDUC = .;
  	label  EDUC = "Education (4 categories, higher = more) of Respondents";
  	format EDUC educf.;                                       /*sets Labels to educ*/
  	
  	/*************
  	Female Dummy
  	*************/
  	
  	if f_gender = 2 then Female = 1;                          /*female response for gender*/
  	else if f_gender = 1 then Female = 0;    				  /*Male choices as 0*/
  	else Female = .;                                          /*all other options missing */
  	label Female = "Dummy Variable of Female Respondents";
  	format Female femalef.;                                   /*label for female dummy*/
  	
  	/*************
  	Party Affiliation or Lean
  	*************/
  	
  	if      F_PARTYSUM_FINAL = 1 then Republican = 1;         /* Republican leaning/choice sum as 1*/
  	else if		F_PARTYSUM_FINAL = 2 then Republican = 0;     /* Democrat/lean coded as 0 */
  	else Republican = .;                                      /* missing and independents coded as . */
  	label Republican = "Dummy Variable of Republican/Right leaning Respondents";
  	format Republican republicanf.;                           /* Label for Republican Dummy */
  	
  	/*************
  	Religion
  	*************/
  	
  	if F_RELIGCAT1 = 1 and F_BORN = 1 then Reltrad = 1;       *Evangelical Protestants;
    else if F_RELIGCAT1 = 1 and F_BORN = 2 then Reltrad = 2;  /* other Protestant */
  	else if F_RELIGCAT1 = 2 then Reltrad = 3;                 * Catholics;
  	else if F_RELIGCAT1 = 3 then Reltrad = 4;                 * Unaffiliated;
  	else if F_RELIGCAT1 = 4 then Reltrad = 5;                 * Other Faiths;
  	else Reltrad = .;
	label Reltrad = "Religious Traditions including Born Again Protestants";
	format Reltrad Reltradf.;                                 * Label for Reltrad ;
	
	/**************
	Income
	***************/
	
	if F_INC_SDT1 = 1 then income = 1;                         * Less than $30,000;
	else if F_INC_SDT1 = 2 then income = 2;                    * $30,000 to less than $40,000;
	else if F_INC_SDT1 = 3 then income = 3;                    * $40,000 to less than $50,000;
	else if F_INC_SDT1 = 4 then income = 4;                    * $50,000 to less than $60,000;
	else if F_INC_SDT1 = 5 then income = 5;                    * $60,000 to less than $70,000;
	else if F_INC_SDT1 = 6 then income = 6;                    * $70,000 to less than $80,000;
	else if F_INC_SDT1 = 7 then income = 7;                    * $80,000 to less than $90,000;
	else if F_INC_SDT1 = 8 then income = 8;                    * $90,000 to less than $100,000;
	else if F_INC_SDT1 = 9 then income = 9;                    * $100,000 or more;
	else income = .;                                           * Missing;
	label income = "Cleaned Income Variable";
	format income incomef.;  	                               * Label for Income;
	
	/*********************
	Deportation as an Important Goal Dummy
	*********************/
	
	if IMMVAL_b_W86 in (1, 2) then deport = 1;       * Respondents who believe deportation as important;
	else if IMMVAL_b_W86 in (3, 4) then deport = 0;  * Respondents who dont believe deportation as important;
	else deport = .;
	label   deport = "Increasing deportations is an important goal";
	format  deport importf.;	                              * Label for Deport;
  	
  	/*****************
  	Age
  	******************/
  	
  	if F_AGECAT = 1 then Age = 1;                             * 18-29;
  	else if F_AGECAT = 2 then Age = 2;                        * 30-49;
  	else if F_AGECAT = 3 then Age = 3;                        * 50-64;
  	else if F_AGECAT = 4 then Age = 4;                        * 65+;
  	else Age = .;                                             * Missing;
  	label age = "Cleaned Age Variable";
  	format age agef.;                                         * Label for Age;
  	
  	/****************
  	Birth Origin
  	*****************/
  	
  	if F_BIRTHPLACE_EXPANDED = 2 then Cbirth = 1;              *United States;
  	else if F_BIRTHPLACE_EXPANDED = 4 then Cbirth = 2;         *Mexico;
  	else if F_BIRTHPLACE_EXPANDED in (1, 5, 6) then Cbirth = 3;*Caribbean;
  	else if F_BIRTHPLACE_EXPANDED = 7 then Cbirth = 4;         *Central America;
  	else if F_BIRTHPLACE_EXPANDED = 3 then Cbirth = 5;         *Other Nations;
  	else Cbirth = .;                                           *Missing;
  	label Cbirth = "Consolidated Country of Birth";
  	format Cbirth cbirthf.;                                    *Label for Country of birth;
  	
  	/******************
  	Immigrant Dummy
  	******************/
  	
  	if IMMGEN2_W86 = 1 then imm = 1;                           * Dummy Variable of Immigrants;
  	else if IMMGEN2_W86 in (2, 3) then imm = 0;                * 2nd and 3rd gen as non-immigrants;
  	else imm = .;                                              * . for Missing responses;
  	label imm = "Cleaned Immigrant Generation Dummy";
  	format imm immf.;                                          * Label for Immigrant Dummy;
  	
  	/************
  	President Approval Dummy
  	*************/
  	
  	if POL1JB_W86 = 1 then pres = 1;                           * Positive Approval of Joe Biden;
  	else if POL1JB_W86 = 2 then pres = 0;                      * Negative Approval of Joe Biden;
  	else pres = .;
  	label pres = "Dummy Variable of Positive Approval of Joe Biden";
  	format pres presf.;                                        * Label for President Approval Dummy;
  	
  	/*******************
  	Consolidated Race
  	*******************/
  	
  	if F_RACECMB = 1 then Racecmb = 1;						   * White Respondents ;
  	else if F_RACECMB = 4 then Racecmb = 2;					   * Mixed Race Respondents;
  	else if F_RACECMB in (2,3,5) then Racecmb = 3;			   * Other Race Respondents;
  	else Racecmb = .;										   * Missing ;
  	label racecmb = "Consolidated Race Variable";
  	format racecmb racef.;
  	
  	/******************
  	Immigrant Generation
  	*******************/
  	
  	if immgen2_w86 = 1 then gen = 1;							*1st Gen;
  	else if immgen2_w86 = 2 then gen = 2;						*2nd Gen;
  	else if immgen2_w86 = 3 then gen = 3;						*3rd Gen;
  	else gen = .;
  	label gen = "Cleaned Immigrant Generation";					*Label for Immigrant Generation;
  	format gen genf.;
  	
  	/*****************
  	Skin Color
  	******************/
  	
  	if 1 <= SKINCLR_W86 <= 4 then skin2 = 0;       				 /* lighter */
	else if 5 <= SKINCLR_W86 <= 10 then skin2 = 1; 				 /* darker  */
	else skin2 = .;                                 			 /* refused (99) */
	label skin2 = "Pew Skin Color Recoding";
	format skin2 skin2f.;
	
	/***************
	Hispanic Origin
	***************/
	
	if F_HISP_ORIGIN = 1 then origin7 = 1;
	else if F_HISP_ORIGIN = 2 then origin7 = 2;
	else if F_HISP_ORIGIN = 3 then origin7 = 3;
	else if F_HISP_ORIGIN = 4 then origin7 = 4;
	else if F_HISP_ORIGIN in (5, 7) then origin7 = 5;
	else if F_HISP_ORIGIN = 8 then origin7 = 6;
	else if F_HISP_ORIGIN in (6, 97) then origin7 = 7;
	else origin7 = .;
	label origin7 = "Hispanic Origin";
	format origin7 origin7f.;
	
	/************
	Language Proficiency (speaking and reading, Spanish and English)
	*************/

	if      LAN1_W86 in (1,2) then SPEAK_S = 1;   * Speaks Spanish very/pretty well;
	else if LAN1_W86 in (3,4) then SPEAK_S = 0;   * Just a little or not at all;
	else SPEAK_S = .;
	label  SPEAK_S = "Speaks Spanish well";
	format SPEAK_S speak_sf.;

	if      LAN2_W86 in (1,2) then READ_S = 1;    * Reads Spanish very/pretty well;
	else if LAN2_W86 in (3,4) then READ_S = 0;    * Just a little or not at all;
	else READ_S = .;
	label  READ_S = "Reads Spanish well";
	format READ_S read_sf.;

	if      LAN3_W86 in (1,2) then SPEAK_E = 1;   * Speaks English very/pretty well;
	else if LAN3_W86 in (3,4) then SPEAK_E = 0;   * Just a little or not at all;
	else SPEAK_E = .;
	label  SPEAK_E = "Speaks English well";
	format SPEAK_E speak_ef.;

	if      LAN4_W86 in (1,2) then READ_E = 1;    * Reads English very/pretty well;
	else if LAN4_W86 in (3,4) then READ_E = 0;    * Just a little or not at all;
	else READ_E = .;
	label  READ_E = "Reads English well";
	format READ_E read_ef.;
  	
  	/*********************** 
  	
  	Cleaned Pew Variables
  	
  	*************************/
  		
	if f_racecmb = 99 then f_racecmb = .; *Race;
	
	if F_EDUCCAT = 99 then f_educcat = .; *Education;
	
	if F_GENDER = 99 then F_GENDER = .;   *Gender;
	else if F_Gender = 3 then f_gender =.; *Other Genders Coded as Missing;
	
	if SKINCLR_W86 = 99 then SKINCLR_W86 = .; *Skin Color; 
	
	if F_PARTYSUM_FINAL = 99 then F_PARTYSUM_FINAL = .; *Party Lean;
	
	if LANG_W86 = 99 then LANG_W86 =.; *Lanugage of Interview;
	if LAN1_W86 = 99 then LAN1_W86 =.; *Hold a Conversation in Spanish;
	if LAN2_W86 = 99 then LAN2_W86 =.; *Ability to Read in Spanish;
	if LAN3_W86 = 99 then LAN3_W86 =.; *Hold a Conversation in English;
	if LAN4_W86 = 99 then LAN4_W86 =.; *Ability to Read in English;
	
	if F_CITIZEN = 99 then F_CITIZEN =.; *Citizenship status;
	

  	RUN; 
  	

 proc contents data=proj.imm_clean varnum;
run;
