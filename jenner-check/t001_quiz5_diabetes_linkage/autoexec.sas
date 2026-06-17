options obs=100;

/* ------------------------------------------------------------------
   Bundle setup: the original quiz reads two datasets from external
   SAS Studio libraries:
       libname classdat "/folders/myfolders/class_data";
       classdat.NhrAbstracts   (hospital admission abstracts)
       classdat.NhrDiagnosis   (diagnosis records, one row per code)
   Those paths are not portable. We stand up two small mock source
   datasets in WORK with the same column names and types the quiz
   reads, so the student's pipeline below runs unchanged.
   ------------------------------------------------------------------ */

/* NhrAbstracts: admission abstracts keyed by encounter id.
   hraAdmDtm is a SAS datetime; the quiz keeps 2003-2004 admissions. */
data NhrAbstracts;
    length hraEncWID 8 hraAdmDtm 8;
    format hraAdmDtm datetime20.;
    input hraEncWID hraAdmDtm :datetime20.;
    datalines;
1001 15JAN2003:08:30:00
1002 03MAR2003:14:00:00
1003 22JUL2004:09:15:00
1004 31DEC2004:23:59:00
1005 01JAN2003:00:00:00
1006 09SEP2004:11:45:00
1007 12FEB2002:10:00:00
1008 05MAY2005:16:20:00
1009 18AUG2003:07:05:00
1010 27NOV2004:13:30:00
;
run;

/* NhrDiagnosis: one row per diagnosis code per encounter.
   hdgcd holds ICD codes; diabetes codes start 250 / E10 / E11. */
data NhrDiagnosis;
    length hdgHraEncWID 8 hdgcd $8;
    input hdgHraEncWID hdgcd $;
    datalines;
1001 I10
1001 E119
1002 J189
1003 2500
1003 N179
1004 K219
1005 E101
1006 R079
1007 E11
1008 250
1009 M545
1010 I639
;
run;
