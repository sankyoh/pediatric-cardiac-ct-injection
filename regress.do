
****************************************************
* regress結果を「粗解析モデル」「調整モデル」で横並び出力
****************************************************

// use df01, clear 
use df01_260822, clear

* アウトカム定義
local outvs ct_subclavian ct_svc ct_right_atrium ct_right_ventricle ct_left_ventricle ct_ventricular_mean score2D_ave score3D_ave

* 曝露変数確認
quietly levelsof expv if !missing(expv), local(levs)
local k : word count `levs'
if (`k' != 2) {
    di as error "このdo-fileは expv が二値（2水準）である前提です。expvの水準数 = `k'"
    di as error "多値カテゴリの場合は、行を増やす設計に変更が必要です。"
    exit 198
}
local base  : word 1 of `levs'
local treat : word 2 of `levs'
fvset base `base' expv



*--- 結果保存（数値で一旦ためる）
tempname P
tempfile RES
postfile `P' str60 outcome int N ///
    double b_cr lb_cr ub_cr p_cr ///
    double b_ad lb_ad ub_ad p_ad using `RES', replace

* 解析
* 全体 -> 3.8kg以上 -> 3.8kg未満
forvalues type = 1/3 {
preserve
if (`type'==2) {
	keep if weight_bin==1
}
if (`type'==3) {
	keep if weight_bin==0
}


	foreach y of local outvs {

		* 表示名：変数ラベルがあればラベル、なければ変数名
		local ylab : variable label `y'
		if "`ylab'"=="" local ylab "`y'"

		*--------------------------
		* 粗解析モデル
		*--------------------------
		quietly regress `y' i.expv
		quietly lincom `treat'.expv
		scalar b0  = r(estimate)
		scalar lb0 = r(lb)
		scalar ub0 = r(ub)
		scalar p0  = r(p)

		*--------------------------
		* 調整モデル
		*--------------------------
		quietly regress `y' i.expv age weight inj
		scalar N = e(N)
		quietly lincom `treat'.expv
		scalar b1  = r(estimate)
		scalar lb1 = r(lb)
		scalar ub1 = r(ub)
		scalar p1  = r(p)

		post `P' ("`ylab'") (N) (b0) (lb0) (ub0) (p0) (b1) (lb1) (ub1) (p1)
	}
restore
}

postclose `P'
use `RES', clear

*--- 表示用（小数点・p値<0.001処理）
foreach v in b_cr lb_cr ub_cr b_ad lb_ad ub_ad {
    gen str20 `v'_s = trim(string(`v', "%9.2f"))
}
foreach v in p_cr p_ad {
    gen str10 `v'_s = cond(`v'<0.001, "<0.001", trim(string(`v', "%9.3f")))
}

order outcome N b_cr_s lb_cr_s ub_cr_s p_cr_s b_ad_s lb_ad_s ub_ad_s p_ad_s
list  outcome N b_cr_s lb_cr_s ub_cr_s p_cr_s b_ad_s lb_ad_s ub_ad_s p_ad_s, sep(8)
