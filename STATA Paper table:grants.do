* Keep only 2016-2021
keep if year >= 2016 & year <= 2021

* Collapse to one observation per state-year (sum totgrants)
collapse (sum) totgrants, by(state year)

gen population = .

* California
replace population = 39250017 if state == "California" & year == 2016
replace population = 39399349 if state == "California" & year == 2017
replace population = 39461588 if state == "California" & year == 2018
replace population = 39437610 if state == "California" & year == 2019
replace population = 39538223 if state == "California" & year == 2020
replace population = 39538223 if state == "California" & year == 2021

* New York
replace population = 19927558 if state == "New York" & year == 2016
replace population = 19827928 if state == "New York" & year == 2017
replace population = 19737524 if state == "New York" & year == 2018
replace population = 19570261 if state == "New York" & year == 2019
replace population = 20201249 if state == "New York" & year == 2020
replace population = 20201249 if state == "New York" & year == 2021

* Florida
replace population = 20612439 if state == "Florida" & year == 2016
replace population = 21007200 if state == "Florida" & year == 2017
replace population = 21299325 if state == "Florida" & year == 2018
replace population = 21498392 if state == "Florida" & year == 2019
replace population = 21733312 if state == "Florida" & year == 2020
replace population = 21733312 if state == "Florida" & year == 2021

* Pennsylvania
replace population = 12784227 if state == "Pennsylvania" & year == 2016
replace population = 12787085 if state == "Pennsylvania" & year == 2017
replace population = 12807060 if state == "Pennsylvania" & year == 2018
replace population = 12820878 if state == "Pennsylvania" & year == 2019
replace population = 13002700 if state == "Pennsylvania" & year == 2020
replace population = 13002700 if state == "Pennsylvania" & year == 2021

* Wisconsin
replace population = 5778708 if state == "Wisconsin" & year == 2016
replace population = 5795858 if state == "Wisconsin" & year == 2017
replace population = 5813568 if state == "Wisconsin" & year == 2018
replace population = 5822434 if state == "Wisconsin" & year == 2019
replace population = 5893718 if state == "Wisconsin" & year == 2020
replace population = 5893718 if state == "Wisconsin" & year == 2021

* Texas
replace population = 27862596 if state == "Texas" & year == 2016
replace population = 28295553 if state == "Texas" & year == 2017
replace population = 28701845 if state == "Texas" & year == 2018
replace population = 29087070 if state == "Texas" & year == 2019
replace population = 29145505 if state == "Texas" & year == 2020
replace population = 29145505 if state == "Texas" & year == 2021
* Create the combined line graph for all states



gen grants_per100k = (totgrants / population) * 100000

twoway ///
    (line grants_per100k year if state == "California",   lcolor(blue))   ///
    (line grants_per100k year if state == "Florida",      lcolor(green))  ///
    (line grants_per100k year if state == "New York",     lcolor(red))    ///
    (line grants_per100k year if state == "Pennsylvania", lcolor(orange)) ///
    (line grants_per100k year if state == "Texas",        lcolor(black))  ///
    (line grants_per100k year if state == "Wisconsin",    lcolor(purple)), ///
    title("Total Grants per 100,000 by State, 2016–2021") ///
    xtitle("Year") ytitle("Grant Funding per 100,000") ///
    xlabel(2016(1)2021, angle(45)) ///
    legend(order(1 "California" 2 "Florida" 3 "New York" ///
                 4 "Pennsylvania" 5 "Texas" 6 "Wisconsin")) ///
    scheme(s2color)
	

* Keep only 1994 and 2020

keep if Year == 1994 | Year == 2020

*percentage change variable

gen cal_pct = (Cal_Number - Cal_Number[1]) / Cal_Number[1] * 100
gen ny_pct  = (NY_Number  - NY_Number[1])  / NY_Number[1]  * 100
gen fl_pct  = (FL_Number  - FL_Number[1])  / FL_Number[1]  * 100
gen pa_pct  = (PA_Number  - PA_Number[1])  / PA_Number[1]  * 100
gen wi_pct  = (WI_Number  - WI_Number[1])  / WI_Number[1]  * 100
gen tx_pct  = (TX_Number  - TX_Number[1])  / TX_Number[1]  * 100

list Year cal_pct ny_pct fl_pct pa_pct wi_pct tx_pct
