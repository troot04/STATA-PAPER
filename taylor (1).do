cd "C:\Users\guettabim\Dropbox\bluezone"

clear
forvalues i=2016/2023 {
	import excel "C:\Users\guettabim\Downloads\a`i'_Grants.xlsx", sheet("Table 1") cellrange(A7)
gen year=`i'
rename A state
rename B totgrants
	drop C-N
	destring tot,replace force
	save g`i'.dta,replace
	clear
	}
	

use g2016.dta

forvalues i=2017/2023 {
	append using g`i'.dta,force
}

sort state year

encode state,gen(pp)

drop if pp==.

drop O-Y
table state,stat(mean pp)

**Wisconsin 69 /Pennsylvania 54 /Texas 63 / New York 44 / Califorina 10 /Florida 16

keep if inlist(pp, 54, 63, 44, 10, 16, 69 )


