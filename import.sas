/*-----------------------------------------------------------
  import.sas
  Purpose: Read the raw Pew file into SAS and save the
           value labels permanently (Raw -> Data)
  Input:   Raw/ATP W86.sav
  Output:  proj.w86, proj.formats
-----------------------------------------------------------*/

%include "/home/u64620538/Immigration/programs/setup.sas";

PROC IMPORT DATAFILE="&root/Raw/ATP W86.sav"
  OUT=proj.w86
  DBMS=sav
  REPLACE;
RUN;

PROC CATALOG;
  COPY IN=work.formats OUT=proj.formats;
RUN;
QUIT;