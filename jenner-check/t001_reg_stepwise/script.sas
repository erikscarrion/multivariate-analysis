/* Adapted from "9705 Final Code.sas" (erikscarrion/multivariate-analysis):
   the stepwise best-subset selection step for the multivariate pea-quality
   regression. Original used ODS PDF output; that's dropped here since only
   the log/listing are captured, but the PROC REG call itself, its six
   response variables, its full predictor list, and its stepwise selection
   options are unmodified. */
proc reg data = work.peas;
	model Flavour Sweet Fruity OffFlavour Mealiness Hardness = Tenderometer DryMatter DryMatterAfterFreezing SucrosePercent TotalGlucose1 TotalGlucose2 Whiteness Colour1 Colour2 Colour3 Skin / selection=stepwise slentry=.15 slstay=.05;
	title "Stepwise Subset Selection";
run;
quit;
