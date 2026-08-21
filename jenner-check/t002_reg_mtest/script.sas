/* Adapted from "9705 Final Code.sas" (erikscarrion/multivariate-analysis):
   the reduced-model multivariate test step, which fits the six pea
   sensory scores against the subset of predictors chosen by the stepwise
   selection step, then runs an MTEST hypothesis test isolating whether
   Colour1 individually contributes. Original used ODS PDF output; that's
   dropped here since only the log/listing are captured. The PROC REG
   call, its reduced predictor list, and both MTEST statements are
   unmodified. */
proc reg data =work.peas;
	MODEL Flavour Sweet Fruity OffFlavour Mealiness Hardness = Tenderometer DryMatter SucrosePercent Colour1 Colour3 Skin;
	OVERALL: MTEST /PRINT CANPRINT MSTAT=EXACT;
	PARTIAL11: MTEST Colour1 /PRINT MSTAT = EXACT;
	TITLE "Checking Colour1";
RUN;
quit;
