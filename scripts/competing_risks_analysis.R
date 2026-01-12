# Competing Risks Analysis for HCC Development in Cirrhosis Patients
#
# This script performs competing risks regression to analyze the risk of
# hepatocellular carcinoma (HCC) development with death as a competing risk.
#
# Author: PLSec Cirrhosis NIDDK Hsu Study
# Date: October 25, 2018

# Load required libraries
library(survival)
library(coxphf)
library(cmprsk)
library(pec)
library(riskRegression)
library(timeROC)
library(splines)
library(dplyr)

# Set working directory (adjust as needed)
# setwd("/Volumes/HoshidaLab/Hoshida_lab/PLSec_cirrhosis_NIDDK_Hsu")

# Load data
# Note: Place your data file in the 'data' directory
d <- read.delim("data/n193_25.10.18.txt", header = TRUE)

# ============================================================================
# Data Preparation
# ============================================================================

# Create risk factor variable with 0/1/2 levels (0 as reference)
d$PAaM_NIDDK3q_n193ref_risk_factor <- factor(
  d$PAaM_NIDDK3q_n193ref_risk,
  levels = c(0, 1, 2)
)

# Create model matrix for competing risks regression
X <- model.matrix(~ PAaM_NIDDK3q_n193ref_risk_factor, data = d)[, -1, drop = FALSE]

# ============================================================================
# Competing Risks Regression
# ============================================================================

# Perform competing risks regression
# - Event of interest: HCC (failcode = 1)
# - Competing event: Death (coded as 2)
# - Censored: No event (cencode = 0)
# - Time converted from days to years

sub1 <- crr(
  ftime   = d$days.to.hcc.or.last.follow.up / 365.25,
  fstatus = d$hcc1.death2,
  cov1    = X,
  failcode = 1,
  cencode  = 0
)

# Display regression results
cat("\n=== Competing Risks Regression Results ===\n")
print(summary(sub1))

# ============================================================================
# Cumulative Incidence Analysis
# ============================================================================

# Calculate cumulative incidence curves by risk group
ci <- cuminc(
  ftime   = d$days.to.hcc.or.last.follow.up / 365.25,
  fstatus = d$hcc1.death2,
  group   = d$PAaM_NIDDK3q_n193ref_risk_factor,
  cencode = 0
)

# Function to extract cumulative incidence at a specific time point
get_cuminc_at_time <- function(ci_obj, time_point, cause = 1) {
  nm <- names(ci_obj)
  keep <- nm[grepl(paste0("\\s", cause, "$"), nm)]
  out <- sapply(keep, function(nm_i) {
    comp <- ci_obj[[nm_i]]
    # comp has $time and $est
    idx <- which.min(abs(comp$time - time_point))
    comp$est[idx]
  })
  names(out) <- sub(paste0("\\s", cause, "$"), "", keep)
  out
}

# Calculate 5-year cumulative incidence for each risk group
cuminc_5yr <- get_cuminc_at_time(ci, time_point = 5, cause = 1)

cat("\n=== 5-Year Cumulative Incidence of HCC by Risk Group ===\n")
print(cuminc_5yr)

# Convert to percentage for easier interpretation
cuminc_5yr_pct <- cuminc_5yr * 100
cat("\n5-Year Cumulative Incidence (%):\n")
print(round(cuminc_5yr_pct, 2))

# ============================================================================
# Save Results
# ============================================================================

# Save regression summary
sink("output/crr_summary.txt")
print(summary(sub1))
sink()

# Save cumulative incidence results
write.csv(
  data.frame(
    Risk_Group = names(cuminc_5yr),
    CumulativeIncidence_5yr = cuminc_5yr,
    CumulativeIncidence_5yr_pct = cuminc_5yr_pct
  ),
  file = "output/cumulative_incidence_5yr.csv",
  row.names = FALSE
)

cat("\nResults saved to 'output' directory.\n")
