/* Adapted from "9705 Final Code.sas" (erikscarrion/multivariate-analysis):
   the canonical correlation analysis step, the paper's core technique --
   relating the six pea sensory scores (WITH) to the reduced set of
   physical/chemical predictors chosen earlier in the script (VAR).
   Original used ODS PDF output; that's dropped here since only the
   log/listing are captured. The PROC CANCORR call and its WITH/VAR
   variable lists are unmodified; DATA=work.peas is added explicitly
   (the original relied on implicit "most recently created dataset"
   defaulting, which this bundle makes explicit for reliability). */
proc cancorr ALL data=work.peas;
	with Flavour Sweet Fruity OffFlavour Mealiness Hardness;
	var Tenderometer DryMatter SucrosePercent Colour1 Colour3 Skin;
run;
quit;
