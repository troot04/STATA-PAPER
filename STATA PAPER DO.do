import excel "combined_state_data2.xlsx", firstrow clear

* California
gen cal_rate = (Cal_Number / Cal_Population) * 100000

* New York
gen ny_rate = (NY_Number / NY_Population) * 100000

* Florida
gen fl_rate = (FL_Number / FL_Population) * 100000

* Pennsylvania
gen pa_rate = (PA_Number / PA_Population) * 100000

* Wisconsin
gen wi_rate = (WI_Number / WI_Population) * 100000

* Texas
gen tx_rate = (TX_Number / TX_Population) * 100000


* Multi-state trend over time

twoway ///
(line cal_rate Year, lcolor(blue)) ///
(line ny_rate Year, lcolor(red)) ///
(line fl_rate Year, lcolor(green)) ///
(line pa_rate Year, lcolor(orange)) ///
(line wi_rate Year, lcolor(purple)) ///
(line tx_rate Year, lcolor(black)), ///
legend(order(1 "California" 2 "New York" 3 "Florida" 4 "Pennsylvania" 5 "Wisconsin" 6 "Texas")) ///
title("DUI Fatal Crash Rates per 100,000 (1994–2020)") ///
ytitle("Rate per 100,000") ///
xtitle("Year") ///
xline(1996 2014 2016, lcolor(green)) ///
text(1 1996 "Cal Med", color(green) placement(e)) ///
text(1 2016 "NY,CA,PA,FL Legal", color(green) placement(e)) ///
text(1 2010.5 "NY Med", color(green) placement(e))

* Large state trend over time

twoway ///
(line cal_rate Year, lcolor(blue))  ///
(line fl_rate Year, lcolor(green))  ///
(line tx_rate Year, lcolor(black)), ///
legend(order(1 "California" 2 "Florida" 3 "Texas")) ///
title("DUI Fatal Crash Rates: Large States") ///
ytitle("Rate per 100,000") ///
xtitle("Year") ///
xline(1996 2016, lcolor(green)) ///
text(7.5 1996 "Cal Med", color(green) placement(e)) ///
text(7.5 2016 "CA Rec & FL Med", color(green) placement(e)) 


* % of fatal crashes caused by drivers with BAC .08+ by state

destring Cal_BAC NY_BAC FL_BAC PA_BAC WI_BAC TX_BAC, replace ignore("%")

twoway ///
(line Cal_BAC Year, lcolor(blue) lwidth(medthick)) ///
(line NY_BAC Year, lcolor(red)) ///
(line FL_BAC Year, lcolor(green)) ///
(line PA_BAC Year, lcolor(orange)) ///
(line WI_BAC Year, lcolor(purple)) ///
(line TX_BAC Year, lcolor(black)), ///
legend(order(1 "California" 2 "New York" 3 "Florida" 4 "Pennsylvania" 5 "Wisconsin" 6 "Texas")) ///
title("Share of Fatal Crashes with BAC ≥ 0.08 by State") ///
ytitle("Percent of Fatal Crashes") ///
xtitle("Year") ///
xline(1996 2014 2016, lcolor(green)) ///
text(35 1996 "Cal Med", color(green) placement(e)) ///
text(15 2016 "NY,CA,PA,FL Legal", color(green) placement(e)) ///
text(15 2010.5 "NY Med", color(green) placement(e))

keep if Year == 2014 | Year == 2016 | Year == 2020

* Calculate percentage changes
gen pct_2014_2016 = ((fl_rate - fl_rate[1]) / fl_rate[1]) * 100 if Year == 2016
gen pct_2016_2020 = ((fl_rate - fl_rate[2]) / fl_rate[2]) * 100 if Year == 2020

* Display results
list Year fl_rate pct_2014_2016 pct_2016_2020
