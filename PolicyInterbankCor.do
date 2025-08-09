***For the interest rates correlations 
clear all

cd "C:\Users\USER\Documents\stata code\interest rates\final"
use "C:\Users\USER\Documents\stata code\interest rates\intermediate\CleanInterest.dta", clear

drop if INTBRate == . | PolicyR == . 


tsset Date


label var INTBRate "Interbank Rate"

tsline L.PolicyR INTBRate, title("Lagged Interbank Rate and Policy Rate") bgcolor(white) plotregion(color(white)) graphregion(color(white))
cor L.PolicyR INTBRate
*0.97
graph save IntBpol, replace


***The interbank rates seem to respond to the policy rates which is good
