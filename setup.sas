/*-----------------------------------------------------------
  setup.sas
  Project: Acculturation, religion, and Latino immigration
           attitudes (Pew ATP Wave 86, 2021 NSL)
  Purpose: Shared settings. Every other program runs this first.
-----------------------------------------------------------*/

%LET root = /home/u64620538/Immigration; /* Change to your own project folder */
LIBNAME proj "&root/Data";
OPTIONS FMTSEARCH=(proj work);
OPTIONS MSGLEVEL=i 
VARINITCHK=error 
MERGENOBY=error;
ODS LISTING GPATH="&root/Output";
ODS GRAPHICS OFF; 