# ═══════════════════════════════════════════════════════════
# MEMBER 4: INFERENTIAL ANALYSIS — F-TEST (VARIANCE RATIO)
# Slide: 8 (Inferential Analysis)
# LOs: LO2, LO6
# Requires: 'accuracy_split' and 'accuracy_cv' from Member 3
# ═══════════════════════════════════════════════════════════

cat("═══════════════════════════════════════\n")
cat("  INFERENTIAL ANALYSIS: F-TEST\n")
cat("═══════════════════════════════════════\n\n")
# ── STEP 1: Check normality assumption (CLT justification) ─
cat("--- Shapiro-Wilk Normality Test (F-Test Assumption Check) ---\n")
cat("Note: n=50 → CLT ensures approximate normality; Shapiro-Wilk confirms.\n\n")

# 1. Visual Proof: Q-Q Plots
par(mfrow = c(1, 2))

qqnorm(accuracy_split, main = "Q-Q Plot: Single Split")
qqline(accuracy_split, col = "red", lwd = 2)

qqnorm(accuracy_cv, main = "Q-Q Plot: 10-Fold CV")
qqline(accuracy_cv, col = "red", lwd = 2)

par(mfrow = c(1, 1)) # Reset plotting area

# 2. Statistical Proof: Shapiro-Wilk Test
sw_split <- shapiro.test(accuracy_split)
sw_cv    <- shapiro.test(accuracy_cv)

cat("Single Split — W =", round(sw_split$statistic, 4),
    " | p-value =", round(sw_split$p.value, 4), "\n")
cat("10-Fold CV  — W =", round(sw_cv$statistic, 4),
    " | p-value =", round(sw_cv$p.value, 4), "\n\n")

# ── STEP 2: State hypotheses clearly ──────────────────────
cat("--- Hypothesis Formulation ---\n")
cat("H0: σ²(split) = σ²(cv)    [Variances are equal]\n")
cat("H1: σ²(split) > σ²(cv)    [Single split has higher variance]\n")
cat("Significance level: α = 0.05 (one-tailed, right-tail)\n\n")

# ── STEP 3: Perform the F-Test ─────────────────────────────
f_test_result <- var.test(x           = accuracy_split,
                          y           = accuracy_cv,
                          alternative = "greater")

cat("--- Full F-Test Output ---\n")
print(f_test_result)

# ── STEP 4: Extract and display key values ─────────────────
f_statistic   <- f_test_result$statistic
p_value       <- f_test_result$p.value
ci_lower      <- f_test_result$conf.int[1]
var_ratio     <- f_test_result$estimate

cat("\n═══════════════════════════════════════\n")
cat("  KEY RESULTS FOR PRESENTATION\n")
cat("═══════════════════════════════════════\n")
cat("F-Statistic (F_cal)  :", round(f_statistic, 4), "\n")
cat("P-Value              :", p_value, "\n")
cat("95% CI Lower Bound   :", round(ci_lower, 2), "(Inf upper)\n")
cat("Observed Variance Ratio:", round(var_ratio, 4), "\n\n")

# ── STEP 5: Automated decision & interpretation ────────────
if (p_value < 0.05) {
  cat("DECISION: Since p-value < 0.05, we REJECT the Null Hypothesis (H0).\n\n")
  cat("INTERPRETATION:\n")
  cat("There is statistically significant evidence at the 5% level that\n")
  cat("the variance of single train-test split accuracies is GREATER than\n")
  cat("the variance of 10-Fold Cross-Validation accuracies.\n\n")
  cat("KEY SENTENCE FOR SLIDE 11:\n")
  cat("'We are 95% confident that the single split variance is at least\n")
  cat(" ", round(ci_lower, 2), "times greater than the CV variance.'\n")
} else {
  cat("DECISION: Fail to reject the Null Hypothesis (H0).\n")
}

# ── STEP 6: Variance comparison visual ────────────────────
variances <- c(var(accuracy_split), var(accuracy_cv))
barplot(variances,
        names.arg = c("Single Split", "10-Fold CV"),
        col       = c("#f97070", "#7ee8a2"),
        main      = "Variance Comparison\n(Single Split vs 10-Fold CV)",
        ylab      = "Variance of Accuracy Scores",
        border    = NA)
text(x   = c(0.7, 1.9),
     y   = variances + 0.000005,
     labels = format(variances, scientific = TRUE, digits = 3),
     cex = 0.85, col = "white")