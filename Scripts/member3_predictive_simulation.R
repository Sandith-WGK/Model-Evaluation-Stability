# ═══════════════════════════════════════════════════════════
# MEMBER 3: PREDICTIVE MODELLING & SIMULATION
# Slide: 9 (Predictive Model & Simulation)
# LOs: LO3, LO4, LO5
# Requires: 'clean_titanic' from Member 1
# Produces: 'accuracy_split' and 'accuracy_cv' for Member 4
# ═══════════════════════════════════════════════════════════

# ── STEP 1: Load required package ─────────────────────────
# install.packages("caret")   # Uncomment if not installed
library(caret)

# Train one final model on the whole dataset to extract insights
final_model <- glm(Survived ~ Pclass + Sex + Age, data = clean_titanic, family = "binomial")

# View the summary
summary(final_model)

# Calculate Odds Ratios (Exponentiated Coefficients)
cat("\n--- Odds Ratios (Impact on Survival) ---\n")
exp(coef(final_model))

# ── STEP 2: Experiment parameters ─────────────────────────
num_iterations <- 50
accuracy_split <- numeric(num_iterations)   # stores single-split accuracies
accuracy_cv    <- numeric(num_iterations)   # stores 10-fold CV accuracies

cat("Starting 50-iteration simulation. Please wait...\n")
cat("Each iteration runs: (1) Single 80/20 split AND (2) 10-Fold CV\n\n")

# ── STEP 3: Main simulation loop ──────────────────────────
for (i in 1:num_iterations) {
  
  set.seed(i)   # Different seed each time — simulates "luck of the draw"
  
  # ── SIMULATION 1: Single Train-Test Split (80/20) ────────
  train_index <- createDataPartition(clean_titanic$Survived, p = 0.8, list = FALSE)
  train_set   <- clean_titanic[ train_index, ]
  test_set    <- clean_titanic[-train_index, ]
  
  model_single  <- glm(Survived ~ Pclass + Sex + Age,
                       data   = train_set,
                       family = "binomial")  # Binomial dist → LO4
  
  probabilities <- predict(model_single, newdata = test_set, type = "response")
  predictions   <- ifelse(probabilities > 0.5, 1, 0)
  actuals       <- as.numeric(as.character(test_set$Survived))
  
  accuracy_split[i] <- sum(predictions == actuals) / length(actuals)
  
  # ── SIMULATION 2: 10-Fold Cross-Validation ───────────────
  train_control <- trainControl(method = "cv", number = 10)
  
  model_cv <- train(Survived ~ Pclass + Sex + Age,
                    data      = clean_titanic,
                    trControl = train_control,
                    method    = "glm",
                    family    = "binomial")
  
  accuracy_cv[i] <- model_cv$results$Accuracy
}

# ── STEP 4: Print variance summary ────────────────────────
cat("═══════════════════════════════════════\n")
cat("  SIMULATION RESULTS\n")
cat("═══════════════════════════════════════\n")
cat("Mean Accuracy — Single Split :", round(mean(accuracy_split), 4), "\n")
cat("Mean Accuracy — 10-Fold CV   :", round(mean(accuracy_cv),    4), "\n")
cat("(Both means should be similar — stability, not accuracy, differs)\n\n")
cat("Variance — Single Split      :", var(accuracy_split), "\n")
cat("Variance — 10-Fold CV        :", var(accuracy_cv),    "\n")
cat("Variance Ratio (approx.)     :", round(var(accuracy_split) / var(accuracy_cv), 1), "× larger\n")

# ── STEP 5: ★ KEY VISUALIZATION — Stability Line Plot ─────
plot(1:num_iterations, accuracy_split,
     type = "l", col = "#f97070", lwd = 2,
     ylim = c(0.70, 0.90),
     xlab = "Iteration (Random Seed)",
     ylab = "Model Accuracy",
     main = "Stability Comparison: Single Split vs. 10-Fold CV\n(50 iterations, same seeds)")

lines(1:num_iterations, accuracy_cv, col = "#7ee8a2", lwd = 2)

# Add mean reference lines (dashed)
abline(h = mean(accuracy_split), col = "#f97070", lty = 2, lwd = 1)
abline(h = mean(accuracy_cv),    col = "#7ee8a2", lty = 2, lwd = 1)

legend("bottomright",
       legend = c("Single Train-Test Split (jagged = high variance)",
                  "10-Fold Cross-Validation (flat = stable)"),
       col    = c("#f97070", "#7ee8a2"),
       lwd    = 2,
       bty    = "n",
       cex    = 0.85)

# Load ggplot2 if not already loaded
library(ggplot2)

# 1. Combine the data into a single dataframe for easy plotting
comparison_df <- data.frame(
  Accuracy = c(accuracy_split, accuracy_cv),
  Method = factor(rep(c("Single Train-Test Split", "10-Fold CV"), each = 50))
)

# 2. Plot 1: Side-by-Side Boxplot
box_plot <-ggplot(comparison_df, aes(x = Method, y = Accuracy, fill = Method)) +
  geom_boxplot(alpha = 0.7) +
  scale_fill_manual(values = c("forestgreen", "steelblue")) +
  theme_minimal() +
  labs(title = "Variance Comparison: Single Split vs. 10-Fold CV",
       subtitle = "Notice the wide spread (whiskers) on the single split",
       y = "Accuracy Score",
       x = "") +
  theme(legend.position = "none")

# 3. Plot 2: Overlapping Density Plot (The Bell Curves)
density_plot <- ggplot(comparison_df, aes(x = Accuracy, fill = Method)) +
  geom_density(alpha = 0.5) +
  scale_fill_manual(values = c("forestgreen", "steelblue")) +
  coord_cartesian(xlim = c(0.72, 0.88)) +  # ← Add this line
  theme_minimal() +
  labs(title = "Distribution of Accuracy Scores over 50 Iterations",
       subtitle = "CV produces a sharp, stable spike; Single Split is widely spread",
       x = "Accuracy Score", y = "Density")

# Print the plots to the screen
print(box_plot)
print(density_plot)
# ═══════════════════════════════════════════════════════════

# ── STEP 6: Export vectors for Member 4 ───────────────────
cat("\n'accuracy_split' and 'accuracy_cv' are ready for Member 4.\n")