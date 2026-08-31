# Data dictionary

These variables are shared by the 2025 and 2026 statistical-support projects. No actual data are included.

| Column name (variable name) | Type | Role in analysis | Notes / description |
| --- | --- | --- | --- |
| `record_id` | Integer / string | ID | Research identifier. Identifier values are not made public. |
| `expv` | Binary | Exposure | 2025: conventional method = 0, trapezoidal cross method = 1. 2026: trapezoidal cross method = 0, new pediatric injection method = 1. |
| `age_text` | String | Not used | Age recorded as text. |
| `age` | Integer | Confounder | Age converted to months (integer). |
| `sex` | String / binary | Not used | Sex. If coded numerically: female = 0, male = 1. |
| `weight` | Real number | Confounder | Body weight (kg). The cutoff for dichotomization is 3.8 kg. |
| `weight_bin` | Binary | Stratification | Below 3.8 kg = 0, at least 3.8 kg = 1. Missing if body weight is missing. |
| `inj` | Binary | Confounder | Injection arm: left (L) = 0, right (R) = 1. |
| `ct_subclavian` | Real number | Outcome | CT value of the subclavian vein on the injection side. |
| `ct_svc` | Real number | Outcome | CT value of the superior vena cava (SVC). |
| `ct_right_atrium` | Real number | Outcome | CT value of the right atrium. |
| `ct_right_ventricle` | Real number | Outcome | CT value of the right ventricle. |
| `ct_left_ventricle` | Real number | Outcome | CT value of the left ventricle. |
| `ct_ventricular_mean` | Real number | Outcome | Mean of the left and right ventricular CT values. If one is missing, use the other value. |
| `score2D_1` | Integer | Outcome | 2D score assigned by reader 1 (1–4). |
| `score2D_2` | Integer | Outcome | 2D score assigned by reader 2 (1–4). |
| `score3D_1` | Integer | Outcome | 3D score assigned by reader 1 (1–4). |
| `score3D_2` | Integer | Outcome | 3D score assigned by reader 2 (1–4). |
| `score2D_ave` | Real number | Outcome | Mean 2D score: `(score2D_1 + score2D_2) / 2`. Missing if either score is missing. |
| `score3D_ave` | Real number | Outcome | Mean 3D score: `(score3D_1 + score3D_2) / 2`. Missing if either score is missing. |

`record_id`, `age_text`, and `sex` are auxiliary fields not used in the analyses and may be omitted. Prepare derived variables in advance using the definitions above, and represent missing numeric values using Stata's numeric missing values.
