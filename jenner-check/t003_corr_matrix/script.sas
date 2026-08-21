/* Adapted from "9705 Final Code.sas" (erikscarrion/multivariate-analysis):
   the correlation step between the six pea sensory response variables,
   run before the canonical correlation analysis. Original used ODS PDF
   output; that's dropped here since only the log/listing are captured.
   The PROC CORR call, its plots=matrix option, and its variable list
   are unmodified. */
proc corr data = work.peas plots=matrix;
	var Flavour Sweet Fruity OffFlavour Mealiness Hardness;
	run;
quit;
