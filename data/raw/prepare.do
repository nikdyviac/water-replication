

			/*Prepare data for regression*/

use water

		/*Generate country x industry identifier*/

egen isoxio = group(iso io1997)				

		/*Generate interaction terms*/

/*Water*/
g lnWiXwj=ln(renewable_p)*di_win1					
g lnWiXwj_grbl=ln(renewable_p)*di_win1_grbl
g lnWiXwj_dind = ln(renewable_p)*di_ind_win1
g lnWiXwj_dind_grbl = ln(renewable_p)*di_ind_win1_grbl

/*Land*/
g lnLAiXlaj=ln(arable_1997p)*land_s

/*Precipitation*/
g pr_lnWiXwj_dind = ln(precip_p)*di_ind_win1
g pr_lnWiXwj_dind_grbl = ln(precip_p)*di_ind_win1_grbl

/*Technology adjustment*/
g lnWiXwj_dind_techadj = ln(renewable_p)*di_ind_win1
replace lnWiXwj_dind_techadj = ln(renewable_p)*di_ind_win1*wf_grbl_ratio_nomiss if (agriculture==1 & wf_grbl_ratio_nomiss!=.)
g lnWiXwj_dind_grbl_techadj = ln(renewable_p)*di_ind_win1_grbl
replace lnWiXwj_dind_grbl_techadj = ln(renewable_p)*di_ind_win1_grbl*wf_grbl_ratio_nomiss if (agriculture==1 & wf_grbl_ratio_nomiss!=.)

/*Below 1500*/
g w1500_wj_Wi=w1500*lnWiXwj
g w1500_wj_grbl_Wi=w1500*lnWiXwj_grbl
g w1500_wj_Wi_dind=w1500*lnWiXwj_dind
g w1500_wj_grbl_Wi_dind=w1500*lnWiXwj_dind_grbl

/*Below 6808*/
sum renew_p if iso=="THA"
gen thai = 0
replace thai = 1 if renew_p <=6808
	
gen thai_water_dind = thai*lnWiXwj_dind	
gen thai_water_dind_grbl = thai*lnWiXwj_dind_grbl

		/*Oil exporters*/

gen oil=.
replace oil=xci if io1997=="211000"
egen exp_tot = total(xci), by(iso)
gen oil_pct = oil/exp_tot
sum oil_pct, de
tab iso if oil_pct>.8, sum(oil_pct)
gen oil_exp = 0
replace oil_exp =1 if iso=="AGO" | iso=="IRN" | iso=="IRQ" | iso=="NGA" | iso=="QAT" | iso=="SAU" | iso=="YEM"

		/*Small country subgroup*/
		
xi: reg lnxci lnWiXwj capital_atkap skill_athk i.iso i.io1997, beta robust
gen country_subgroup = e(sample)

		/*Five most/least water abundant countries, per capita*/
		
xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust   
egen renew_p_rank = group(renew_p) if e(sample)==1
sum renew_p_rank
gen top5_renew_p = 0
replace top5_renew_p = 1 if renew_p_rank>=64 & renew_p_rank!=.
gen bot5_renew_p = 0
replace bot5_renew_p = 1 if renew_p_rank<=5 & renew_p_rank!=.

		/*Five most/least water abundant countries*/

xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust   
egen renew_rank = group(renewable) if e(sample)==1
sum renew_rank
gen top5_renew = 0
replace top5_renew = 1 if renew_rank>=62 & renew_rank!=.            
gen bot5_renew = 0
replace bot5_renew = 1 if renew_rank<=5 & renew_rank!=.

		/*Five largest countries*/

xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust   
gen gdp = exp(ln_y)*pop
egen gdp_rank = group(gdp) if e(sample)==1
sum gdp_rank
gen top5_gdp = 0
replace top5_gdp = 1 if gdp_rank>=63 & gdp_rank!=.   

		/*Five richest countries*/

xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust   
egen lny_rank = group(ln_y) if e(sample)==1
sum lny_rank
gen top5_lny = 0
replace top5_lny = 1 if lny_rank>=63 & lny_rank!=.   

		/*Five poorest countries*/

xi: reg lnxci lnWiXwj_dind capital_atkap skill_athk lnLAiXlaj i.iso i.io1997, beta robust  
gen bot5_lny = 0
replace bot5_lny = 1 if lny_rank<=5 & lny_rank!=.   

save water_reg, replace		

