# R Package Requirements for Survival Analysis
# Install these packages before running the analysis

required_packages <- c(
  "survival",      # Core survival analysis functions
  "coxphf",        # Firth's penalized Cox regression
  "cmprsk",        # Competing risks regression (crr function)
  "pec",           # Prediction error curves
  "riskRegression",# Risk regression models
  "timeROC",       # Time-dependent ROC curves
  "splines",       # Spline functions (usually base R)
  "dplyr"          # Data manipulation
)

# Function to install missing packages
install_if_missing <- function(packages) {
  new_packages <- packages[!(packages %in% installed.packages()[,"Package"])]
  if(length(new_packages) > 0) {
    install.packages(new_packages, repos = "https://cloud.r-project.org/")
  }
}

# Install missing packages
install_if_missing(required_packages)

# Load all packages
lapply(required_packages, library, character.only = TRUE)

cat("All required packages installed and loaded successfully.\n")
