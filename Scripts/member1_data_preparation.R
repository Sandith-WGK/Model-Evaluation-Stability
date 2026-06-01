# ═══════════════════════════════════════════════════════════
# MEMBER 1: DATA COLLECTION & PREPROCESSING
# Slides: 5 (Data Collection) & 6 (Data Preprocessing)
# LOs: LO1, LO4
# ═══════════════════════════════════════════════════════════

# ── STEP 1: Install & load required packages ──────────────
# Uncomment the line below if packages are not yet installed:
# install.packages(c("titanic", "dplyr"))

library(titanic)
library(dplyr)

# ── STEP 2: Load raw dataset ───────────────────────────────
raw_data <- titanic_train

cat("Raw dataset dimensions: ", nrow(raw_data), "rows x", ncol(raw_data), "columns\n")

# ── STEP 3: Feature selection & missing value removal ──────
clean_titanic <- raw_data %>%
  select(Survived, Pclass, Sex, Age) %>%
  na.omit()

cat("Cleaned dataset dimensions: ", nrow(clean_titanic), "rows x", ncol(clean_titanic), "columns\n")
cat("Rows removed (missing Age): ", nrow(raw_data) - nrow(clean_titanic), "\n\n")

# ── STEP 4: Convert categoricals to factors ────────────────
clean_titanic$Survived <- as.factor(clean_titanic$Survived)
clean_titanic$Pclass   <- as.factor(clean_titanic$Pclass)
clean_titanic$Sex      <- as.factor(clean_titanic$Sex)

# ── STEP 5: Verify structure ───────────────────────────────
cat("--- Dataset Structure After Cleaning ---\n")
str(clean_titanic)

cat("\n--- Summary of Cleaned Data ---\n")
summary(clean_titanic)

# ── OUTPUT: 'clean_titanic' is now ready for Members 2, 3 & 4 ──