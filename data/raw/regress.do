
		
			/*Regression results in Tables 2-4, A2-A3*/
			
/* Each block of code corresponds to one column in a table

	The process:
		1. Run regression to mark observations in the sample
		2. Normalize variables using only observations in the sample
		3. Rerun regression with normalized variables to compute beta coefficients
		4. Run each regression three times to compute multi-way clustered standard errors following Cameron, Gelbach, and Miller 2011
				Stderr_correct = sqrt(stderrG^2 + stderrH^2 - stderrGH^2)
		5. Results recorded in file with name corresponding to table in paper */

use water_reg

	/*Table 2: Water, capital, skilled labor, land*/
		
/*Direct, blue*/		
xi: reg lnxci lnWiXwj capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust               
zscore lnxci if e(sample)==1
zscore lnWiXwj if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen
xi: reg z_lnxci z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen
xi: reg z_lnxci z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen
drop z_*
 
/*Direct and indirect, blue*/		 
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust              
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen
drop z_*

/*Direct, green and blue*/		 
xi: reg lnxci lnWiXwj_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust               
zscore lnxci if e(sample)==1
zscore lnWiXwj_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen 
xi: reg z_lnxci z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen
xi: reg z_lnxci z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen
drop z_*

/*Direct and indirect, green and blue*/		 
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust         
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table2, noparen 
drop z_*

	/*Table 2: Water, capital, skilled labor, land, contractablity*/

/*Direct, blue*/				
xi: reg lnxci lnWiXwj capital_atkap skill_athk lnLAiXlaj frac_lib_diff_int i.iso i.io1997, beta robust              
zscore lnxci if e(sample)==1
zscore lnWiXwj if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
zscore frac_lib_diff_int if e(sample)==1
xi: reg z_lnxci z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
xi: reg z_lnxci z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
xi: reg z_lnxci z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
drop z_*

/*Direct and indirect, blue*/		 
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj frac_lib_diff_int i.iso i.io1997, beta robust               
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
zscore frac_lib_diff_int if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
drop z_*

/*Direct, green and blue*/	
xi: reg lnxci lnWiXwj_grbl capital_atkap skill_athk lnLAiXlaj frac_lib_diff_int i.iso i.io1997, beta robust             
zscore lnxci if e(sample)==1
zscore lnWiXwj_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
zscore frac_lib_diff_int if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
xi: reg z_lnxci z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
xi: reg z_lnxci z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
drop z_*

/*Direct and indirect, green and blue*/		 	 
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj frac_lib_diff_int i.iso i.io1997, beta robust               
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
zscore frac_lib_diff_int if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_frac_lib_diff_int using table2, noparen 
drop z_*

		/*Table 3: Robustness checks - precipitation*/
		
/*Direct and indirect, blue*/	
xi: reg lnxci pr_lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust               
zscore lnxci if e(sample)==1
zscore pr_lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_pr_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_pr_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_pr_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_pr_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_pr_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_pr_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
drop z_*

/*Direct and indirect, green and blue*/		 	 
xi: reg lnxci pr_lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust               
zscore lnxci if e(sample)==1
zscore pr_lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_pr_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_pr_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_pr_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_pr_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_pr_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_pr_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
drop z_*

		/*Table 3: Robustness checks - technology adjustment*/

/*Direct and indirect, blue*/	
xi: reg lnxci lnWiXwj_dind_techadj capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_techadj if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen
drop z_*

/*Direct and indirect, green and blue*/		 	 
xi: reg lnxci lnWiXwj_dind_grbl_techadj capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl_techadj if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl_techadj z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
drop z_*

		/*Table 3: Robustness checks - excludes large oil and gas exporters*/

/*Direct and indirect, blue*/	
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if oil_exp==0, beta robust   
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen
drop z_*

/*Direct and indirect, green and blue*/		 	 
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if oil_exp==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
drop z_*

		/*Table 3: Robustness checks - excludes oil and gas industry*/

/*Direct and indirect, blue*/	
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if io1997!="211000", beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
drop z_*

/*Direct and indirect, green and blue*/		 	 
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if io1997!="211000", beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table3, noparen 
drop z_*

		/*Table 3: Robustness checks - Tobit zeros*/

/*Direct and indirect, blue*/	
xi: tobit xci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, robust ll              
zscore xci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
sum z_xci if e(sample)==1
local min = r(min)
xi: tobit z_xci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso) ll     /*ll w/0 argument assumes censoring point is min of depvar*/
margins, dydx(z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj) pred(e(`min',.)) post
outreg2 using table3, noparen 
sum z_xci if e(sample)==1
local min = r(min)
xi: tobit z_xci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997) ll     /*ll w/0 argument assumes censoring point is min of depvar*/
margins, dydx(z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj) pred(e(`min',.)) post
outreg2 using table3, noparen 
sum z_xci if e(sample)==1
local min = r(min)
xi: tobit z_xci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio) ll     /*ll w/0 argument assumes censoring point is min of depvar*/
margins, dydx(z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj) pred(e(`min',.)) post
outreg2 using table3, noparen 
drop z_*

/*Direct and indirect, green and blue*/		 	 
xi: tobit xci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, robust ll             
zscore xci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
sum z_xci if e(sample)==1
local min = r(min)
xi: tobit z_xci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso) ll     /*ll w/0 argument assumes censoring point is min of depvar*/
margins, dydx(z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj) pred(e(`min',.)) post
outreg2 using table3, noparen 
sum z_xci if e(sample)==1
local min = r(min)
xi: tobit z_xci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997) ll     /*ll w/0 argument assumes censoring point is min of depvar*/
margins, dydx(z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj) pred(e(`min',.)) post
outreg2 using table3, noparen
sum z_xci if e(sample)==1
local min = r(min)
xi: tobit z_xci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio) ll     /*ll w/0 argument assumes censoring point is min of depvar*/
margins, dydx(z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj) pred(e(`min',.)) post
outreg2 using table3, noparen 
drop z_*

		/*Table 4: Below 1500 interaction*/

/*Direct and indirect, blue*/		
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj w1500_wj_Wi_dind i.iso i.io1997, beta robust          
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
zscore w1500_wj_Wi_dind if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_Wi_dind i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_Wi_dind using table4, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_Wi_dind i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_Wi_dind using table4, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_Wi_dind i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_Wi_dind using table4, noparen 
drop z_*

/*Direct and indirect, green and blue*/		 	 
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj w1500_wj_grbl_Wi_dind i.iso i.io1997, beta robust               
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
zscore w1500_wj_grbl_Wi_dind if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_grbl_Wi_dind i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_grbl_Wi_dind using table4, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_grbl_Wi_dind i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_grbl_Wi_dind using table4, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_grbl_Wi_dind i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj z_w1500_wj_grbl_Wi_dind using table4, noparen
drop z_*

		/*Table 4: Below 6808 interaction*/

/*Direct and indirect, blue*/		
xi: reg lnxci thai_water_dind lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust             
zscore thai_water_dind if e(sample)==1
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_thai_water_dind z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_thai_water_dind z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table4, noparen
xi: reg z_lnxci z_thai_water_dind z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_thai_water_dind z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table4, noparen
xi: reg z_lnxci z_thai_water_dind z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_thai_water_dind z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using table4, noparen
drop z_*

/*Direct and indirect, green and blue*/		 	 
xi: reg lnxci thai_water_dind_grbl lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust               
zscore thai_water_dind_grbl if e(sample)==1
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_thai_water_dind_grbl z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_thai_water_dind_grbl z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table4, noparen
xi: reg z_lnxci z_thai_water_dind_grbl z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_thai_water_dind_grbl z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table4, noparen
xi: reg z_lnxci z_thai_water_dind_grbl z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_thai_water_dind_grbl z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using table4, noparen
drop z_*

		/*Table A2: Determinants of comparative advantage - water only*/
		
/*Direct, blue*/		 	 		
xi: reg lnxci lnWiXwj i.iso i.io1997, beta robust               
zscore lnxci if e(sample)==1
zscore lnWiXwj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj using tablea2, noparen 
drop z_*

/*Direct and indirect, blue*/		 	 		
xi: reg lnxci lnWiXwj_dind i.iso i.io1997, beta robust         
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind using tablea2, noparen 
drop z_*

/*Direct, green and blue*/
xi: reg lnxci lnWiXwj_grbl i.iso i.io1997, beta robust          
zscore lnxci if e(sample)==1
zscore lnWiXwj_grbl if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_grbl i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_grbl using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_grbl i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_grbl using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_grbl i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_grbl using tablea2, noparen 
drop z_*

/*Direct and indirect, green and blue*/
xi: reg lnxci lnWiXwj_dind_grbl i.iso i.io1997, beta robust     
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl using tablea2, noparen 
drop z_*

		/*Table A2: Comparative advantage - water only with small country subgroup*/
	
/*Direct, blue*/		 	 		
xi: reg lnxci lnWiXwj i.iso i.io1997 if country_subgroup==1, beta robust              
zscore lnxci if e(sample)==1
zscore lnWiXwj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj using tablea2, noparen 
drop z_*

/*Direct and indirect, blue*/	
xi: reg lnxci lnWiXwj_dind i.iso i.io1997 if country_subgroup==1, beta robust         
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind using tablea2, noparen 
drop z_*

/*Direct, green and blue*/	
xi: reg lnxci lnWiXwj_grbl i.iso i.io1997 if country_subgroup==1, beta robust          
zscore lnxci if e(sample)==1
zscore lnWiXwj_grbl if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_grbl i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_grbl using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_grbl i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_grbl using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_grbl i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_grbl using tablea2, noparen 
drop z_*

/*Direct and indirect, green and blue*/	
xi: reg lnxci lnWiXwj_dind_grbl i.iso i.io1997 if country_subgroup==1, beta robust      
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl using tablea2, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl using tablea2, noparen 
drop z_*

		/*Table A3: Robustness checks - excludes five most water abundant countries, per capita*/		

/*Direct and indirect, blue*/
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if top5_renew_p==0, beta robust   
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

/*Direct and indirect, green and blue*/
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if top5_renew_p==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

		/*Table A3: Robustness checks - excludes five most water abundant countries*/		

/*Direct and indirect, blue*/
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if top5_renew==0, beta robust   
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

/*Direct and indirect, green and blue*/
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if top5_renew==0, beta robust   
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

		/*Table A3: Robustness checks - excludes five largest countries*/		

/*Direct and indirect, blue*/
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if top5_gdp==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

/*Direct and indirect, green and blue*/
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if top5_gdp==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

		/*Table A3: Robustness checks - excludes five richest countries*/		

/*Direct and indirect, blue*/
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if top5_lny==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

/*Direct and indirect, green and blue*/
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if top5_lny==0, beta robust   
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

		/*Table A3: Robustness checks - excludes five poorest countries*/		

/*Direct and indirect, blue*/
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if bot5_lny==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

/*Direct and indirect, green and blue*/
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if bot5_lny==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

		/*Table A3: Robustness checks - excludes five least water abundant countries, per capita*/		

/*Direct and indirect, blue*/
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if bot5_renew_p==0, beta robust
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

/*Direct and indirect, green and blue*/
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if bot5_renew_p==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

		/*Table A3: Robustness checks - excludes five least water abundant countries*/		

/*Direct and indirect, blue*/
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if bot5_renew==0, beta robust  
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

/*Direct and indirect, green and blue*/
xi: reg lnxci lnWiXwj_dind_grbl capital_atkap skill_athk lnLAiXlaj i.iso i.io1997 if bot5_renew==0, beta robust   
zscore lnxci if e(sample)==1
zscore lnWiXwj_dind_grbl if e(sample)==1
zscore capital_atkap if e(sample)==1
zscore skill_athk if e(sample)==1
zscore lnLAiXlaj if e(sample)==1
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster iso)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster io1997)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
xi: reg z_lnxci z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj i.iso i.io1997, vce(cluster isoxio)
outreg2 z_lnWiXwj_dind_grbl z_capital_atkap z_skill_athk z_lnLAiXlaj using tablea3, noparen 
drop z_*

