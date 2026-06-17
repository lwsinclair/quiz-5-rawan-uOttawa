****************************************

EPI5143 Winter 2020 - Quiz 5
Student: Rizwan Awan (6850687)

****************************************;

/* Adapted for Jenner: external SAS Studio libraries classdat/quiz5
   are replaced by mock WORK source datasets created in autoexec.sas,
   the pipeline logic itself is unchanged. */

data spine;
	set NhrAbstracts;
	if year(datepart(hraAdmDtm)) in (2003,2004) then output;
		else delete;
	run;
*Created spine dataset from NhrAbstracts;
*Kept only only admissions between Jan 1 2003 and Dec 31 2004;

proc sort data=spine nodupkey;
	by hraEncWID;
	run;
*Sorted spine dataset by hraEncWID and removed duplicates;

proc sort data=NhrDiagnosis out=diagnosis;
	by hdgHraEncWID;
	run;
*Created duplicate dataset of NhrDiagnosis;
*Sorted by hdgHraEncWID;

data diabetes;
	set diagnosis;
		by hdgHraEncWID;
	if first.hdgHraEncWID then DM=0;
	if hdgcd in:('250' 'E11' 'E10') then DM=1;
	if last.hdgHraEncWID then output;
	retain DM;
	run;
*Created diabetes dataset with variable 'DM' to flag diabetes codes;
*Flattened file, one row per encounter;

data linked;
	merge
		spine (in=a)
		diabetes (in=b rename=(hdgHraEncWID=hraEncWID));
	if DM=. then DM=0;
	by hraEncWID;
	if a;
	run;
*Left-joined spine and diabetes dataset by encounter ID;
*Converted all missing DM values to DM=0;

proc freq data=linked;
	table DM;
	run;
*Created frequency table for linked dataset;
