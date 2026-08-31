/**********************************************************************
  Weighted kappa (Cohen) for 2D and 3D scores
  - score2D_1 vs score2D_2
  - score3D_1 vs score3D_2

  Requirements:
    df01.dta is in the current working directory (or edit local dta)

  Notes:
    - kap computes Cohen's kappa for two (unique) raters.
    - Weighted kappa:
        wgt(w)  : linear weights  1 - |i-j|/(k-1)
        wgt(w2) : quadratic       1 - ((i-j)/(k-1))^2
      (See Stata manual [R] kappa.)  :contentReference[oaicite:1]{index=1}
**********************************************************************/

version 17.0
clear all
set more off
capture log close _all

*---- user settings ---------------------------------------------------
// local dta "df01.dta"
local dta "df01_260822.dta"

* log with timestamp (optional)
local today = string(date(c(current_date),"DMY"), "%tdCCYYNNDD")
local hh = substr("`c(current_time)'",1,2)
local mm = substr("`c(current_time)'",4,2)
local stamp "`today'_`hh'`mm'"
log using "kappa_`stamp'.log", text replace

*---- load data -------------------------------------------------------
use "`dta'", clear

*---- sanity checks ---------------------------------------------------
confirm variable score2D_1 score2D_2 score3D_1 score3D_2

di as txt "============================================================"
di as txt "Check distributions (including missing)"
foreach v in score2D_1 score2D_2 score3D_1 score3D_2 {
    di as txt "---- `v' ----"
    tab `v', missing
    * If your ratings are NOT integers, weighted kappa with absolute may require recoding.
    capture assert floor(`v')==`v' if !missing(`v')
    if (_rc) di as err "NOTE: `v' has non-integer values. Consider recoding or using appropriate options."
}

*---- helper: run kappa and post results ------------------------------
tempfile res
tempname ph
postfile `ph' str2 modality str10 weighttype ///
    double N kappa se z p prop_o prop_e ///
    using "`res'", replace

* modality list: (label, var1, var2) 
local mods 2D score2D_1 score2D_2 3D score3D_1 score3D_2
local n : word count `mods'

forvalues i = 1(3)`n' {
    local lab : word `i' of `mods'
    local j = `i' + 1
    local k = `i' + 2
    local v1 : word `j' of `mods'
    local v2 : word `k' of `mods'

    di as txt "============================================================"
    di as txt "`lab' agreement: `v1' vs `v2'"

    preserve
        keep if !missing(`v1', `v2')
        di as txt "Complete-case N (`lab') = " _N
        tab `v1' `v2', missing

        * 0) Unweighted kappa
        quietly kap `v1' `v2'
        local p0 = 2*normal(-abs(r(z)))
        post `ph' ("`lab'") ("unweighted") ///
            (r(N)) (r(kappa)) (r(se)) (r(z)) (`p0') (r(prop_o)) (r(prop_e))

        * 1) Linear weighted kappa (w)
        quietly kap `v1' `v2', wgt(w)
        local pw = 2*normal(-abs(r(z)))
        post `ph' ("`lab'") ("w (linear)") ///
            (r(N)) (r(kappa)) (r(se)) (r(z)) (`pw') (r(prop_o)) (r(prop_e))

        * 2) Quadratic weighted kappa (w2)
        quietly kap `v1' `v2', wgt(w2)
        local pw2 = 2*normal(-abs(r(z)))
        post `ph' ("`lab'") ("w2 (quadratic)") ///
            (r(N)) (r(kappa)) (r(se)) (r(z)) (`pw2') (r(prop_o)) (r(prop_e))
    restore
}

postclose `ph'

*---- show summary table ----------------------------------------------
use "`res'", clear
format N %9.0g
format kappa se %6.4f
format z %6.2f
format p %7.4f
format prop_o prop_e %6.4f

sort modality weighttype
di as txt "============================================================"
di as txt "Summary (saved in: `res')"
list, noobs abbreviate(24) sepby(modality)

log close
di as txt "Done. Log saved: kappa_`stamp'.log"