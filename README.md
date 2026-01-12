# Competing Risks Survival Analysis for HCC in Cirrhosis Patients

This repository contains R code for analyzing hepatocellular carcinoma (HCC) development risk in cirrhosis patients using competing risks regression methodology.

## Study Overview

**Study**: PLSec Cirrhosis NIDDK Hsu Study
**Sample Size**: 193 patients
**Outcome**: HCC development with death as a competing risk
**Follow-up**: Time measured in years (converted from days)

## Project Structure

```
.
├── data/                          # Place your data files here
│   └── n193_25.10.18.txt         # Main dataset (not included in repo)
├── scripts/                       # Analysis scripts
│   └── competing_risks_analysis.R # Main competing risks analysis
├── output/                        # Analysis results and figures
├── requirements.R                 # R package installation script
└── README.md                      # This file
```

## Key Findings

### Competing Risks Regression Results

The analysis uses the Fine-Gray subdistribution hazard model to assess the effect of risk factors on HCC development, accounting for death as a competing risk.

**Risk Factor Associations:**
- **Risk Factor 1**: Subdistribution HR = 2.84 (95% CI: 1.07-7.53, p = 0.036)
- **Risk Factor 2**: Subdistribution HR = 3.70 (95% CI: 1.32-10.40, p = 0.013)

### 5-Year Cumulative Incidence of HCC

| Risk Group | 5-Year Cumulative Incidence |
|------------|----------------------------|
| 0 (Low)    | 1.86%                      |
| 1 (Medium) | 5.43%                      |
| 2 (High)   | 17.91%                     |

The results show a clear dose-response relationship, with higher risk groups having substantially increased cumulative incidence of HCC at 5 years.

## Prerequisites

### R Version
- R version 3.5.0 or higher recommended

### Required R Packages
- `survival` - Core survival analysis functions
- `coxphf` - Firth's penalized Cox regression
- `cmprsk` - Competing risks regression (Fine-Gray model)
- `pec` - Prediction error curves
- `riskRegression` - Risk regression models
- `timeROC` - Time-dependent ROC curve analysis
- `splines` - Spline functions (usually included with base R)
- `dplyr` - Data manipulation

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/my_first_repository.git
cd my_first_repository
```

### 2. Install Required Packages

Run the following in R:

```r
source("requirements.R")
```

This will automatically install any missing packages and load them.

## Usage

### 1. Prepare Your Data

Place your data file `n193_25.10.18.txt` in the `data/` directory. The data should include:

**Required columns:**
- `days.to.hcc.or.last.follow.up` - Follow-up time in days
- `hcc1.death2` - Event status (0 = censored, 1 = HCC, 2 = death)
- `PAaM_NIDDK3q_n193ref_risk` - Risk factor variable (0, 1, or 2)

### 2. Run the Analysis

```r
source("scripts/competing_risks_analysis.R")
```

### 3. View Results

Results will be saved in the `output/` directory:
- `crr_summary.txt` - Detailed competing risks regression results
- `cumulative_incidence_5yr.csv` - 5-year cumulative incidence by risk group

## Methodology

### Competing Risks Framework

This analysis uses the **Fine-Gray subdistribution hazard model** implemented via the `crr()` function from the `cmprsk` package. This approach is appropriate when:

1. Multiple types of events can occur (HCC development or death)
2. The occurrence of one event precludes the occurrence of others
3. Interest lies in the cumulative incidence of the primary event (HCC)

### Model Specification

```
Subdistribution hazard model:
- Time scale: Years (converted from days)
- Event of interest: HCC (failcode = 1)
- Competing event: Death (coded as 2)
- Censoring: No event (cencode = 0)
- Covariates: Risk factor levels (1 and 2, with 0 as reference)
```

### Statistical Output

1. **Subdistribution Hazard Ratios (sHR)**: Quantify the effect of risk factors on the subdistribution hazard of HCC
2. **Cumulative Incidence Function (CIF)**: Estimates the probability of HCC occurrence by a given time, accounting for competing risks
3. **5-Year Cumulative Incidence**: Probability of HCC development within 5 years for each risk group

## Interpretation

The subdistribution hazard ratio (sHR) represents the relative increase in the instantaneous risk of HCC at any time point, accounting for the competing risk of death. The cumulative incidence provides the absolute risk of HCC development over time.

Key interpretation points:
- Patients in risk group 2 have 3.70 times the subdistribution hazard of HCC compared to risk group 0
- By 5 years, approximately 18% of high-risk patients develop HCC, compared to only 2% in the low-risk group
- These estimates account for the competing risk of death without HCC

## References

1. Fine JP, Gray RJ. A proportional hazards model for the subdistribution of a competing risk. *Journal of the American Statistical Association*. 1999;94(446):496-509.

2. Scrucca L, Santucci A, Aversa F. Competing risk analysis using R: an easy guide for clinicians. *Bone Marrow Transplantation*. 2007;40(4):381-387.

3. Austin PC, Fine JP. Practical recommendations for reporting Fine-Gray model analyses for competing risk data. *Statistics in Medicine*. 2017;36(27):4391-4400.

## License

This project is licensed under the MIT License.

## Contact

For questions or collaboration inquiries, please contact the study team.
