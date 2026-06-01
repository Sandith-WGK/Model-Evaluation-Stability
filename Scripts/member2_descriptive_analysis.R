# ═══════════════════════════════════════════════════════════
# MEMBER 2: DESCRIPTIVE ANALYSIS & VISUALIZATION
# Slide: 7 (Descriptive Analysis)
# LOs: LO1, LO4
# Requires: 'clean_titanic' from Member 1
# ═══════════════════════════════════════════════════════════

# ── SECTION A: Numerical Descriptive Statistics ────────────
cat("═══════════════════════════════════════\n")
cat("  DESCRIPTIVE STATISTICS SUMMARY\n")
cat("═══════════════════════════════════════\n\n")

# Overall counts
cat("Total passengers (cleaned):", nrow(clean_titanic), "\n")

# Survival breakdown
survival_counts <- table(clean_titanic$Survived)
cat("\n--- Survival Counts ---\n")
print(survival_counts)
cat("Survival Rate: ", round(prop.table(survival_counts)["1"] * 100, 1), "%\n")

# Age statistics
cat("\n--- Age Statistics ---\n")
cat("Mean Age  :", round(mean(clean_titanic$Age), 2), "years\n")
cat("Std Dev   :", round(sd(clean_titanic$Age), 2), "years\n")
cat("Min Age   :", min(clean_titanic$Age), "years\n")
cat("Max Age   :", max(clean_titanic$Age), "years\n")
cat("Median Age:", median(clean_titanic$Age), "years\n")

# ── SECTION B: Survival rates by predictors ───────────────
cat("\n--- Survival Rate by SEX (justifies predictor choice) ---\n")
sex_survival <- prop.table(table(clean_titanic$Sex, clean_titanic$Survived), margin = 1)
print(round(sex_survival * 100, 1))

cat("\n--- Survival Rate by PASSENGER CLASS (justifies predictor choice) ---\n")
class_survival <- prop.table(table(clean_titanic$Pclass, clean_titanic$Survived), margin = 1)
print(round(class_survival * 100, 1))

# ── SECTION C: Visualizations (set 2x2 plot layout) ───────
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))

# Plot 1: Survival Count Bar Chart
barplot(survival_counts,
        main  = "Survival Count (n=714)",
        names.arg = c("Did Not Survive (0)", "Survived (1)"),
        col   = c("#f97070", "#7ee8a2"),
        ylab  = "Number of Passengers",
        ylim  = c(0, 500),
        border = NA)

# Plot 2: Passenger Class Distribution
pclass_counts <- table(clean_titanic$Pclass)
barplot(pclass_counts,
        main  = "Passenger Class Distribution",
        names.arg = c("1st Class", "2nd Class", "3rd Class"),
        col   = c("#4f9cf9", "#7eb4f9", "#b0d0fb"),
        ylab  = "Number of Passengers",
        border = NA)

# Plot 3: Age by Survival Status (Boxplot)
boxplot(Age ~ Survived,
        data   = clean_titanic,
        main   = "Age Distribution by Survival",
        names  = c("Did Not Survive", "Survived"),
        col    = c("#f97070", "#7ee8a2"),
        ylab   = "Age (Years)",
        xlab   = "Survival Status",
        border = "#4a5568")

# Plot 4: Survival rate by Sex (Stacked proportional bar chart)
sex_surv_table <- prop.table(table(clean_titanic$Sex, clean_titanic$Survived), margin = 1)
barplot(t(sex_surv_table),
        main   = "Survival Rate by Sex",
        col    = c("#f97070", "#7ee8a2"),
        legend = c("Did Not Survive", "Survived"),
        args.legend = list(x = "topright", bty = "n", cex = 0.8),
        ylab   = "Proportion",
        border = NA)

# Reset plot layout
par(mfrow = c(1, 1))

# Set up plotting area for 2 graphs side-by-side
par(mfrow = c(1, 2))

# Mosaic Plot 1: Survival by Sex
mosaicplot(~ Sex + Survived, data = clean_titanic, 
           color = c("salmon", "lightgreen"), 
           main = "Survival Proportion by Sex",
           xlab = "Passenger Sex", ylab = "Survived (0 = No, 1 = Yes)")

# Mosaic Plot 2: Survival by Passenger Class
mosaicplot(~ Pclass + Survived, data = clean_titanic, 
           color = c("salmon", "lightgreen"), 
           main = "Survival Proportion by Class",
           xlab = "Passenger Class", ylab = "Survived (0 = No, 1 = Yes)")

par(mfrow = c(1, 1)) # Reset