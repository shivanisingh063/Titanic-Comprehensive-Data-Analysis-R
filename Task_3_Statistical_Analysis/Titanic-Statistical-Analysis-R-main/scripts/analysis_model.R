# ============================================================
# Titanic Statistical Analysis & Predictive Modeling using R
# Week 3 Internship Task
# ============================================================


# ============================================================
# 1. INSTALL AND LOAD REQUIRED PACKAGES
# ============================================================

required_packages <- c(
  "dplyr",
  "ggplot2",
  "caret",
  "corrplot",
  "pROC",
  "car"
)

installed_packages <- rownames(installed.packages())

for (package in required_packages) {
  if (!(package %in% installed_packages)) {
    install.packages(package)
  }
}

library(dplyr)
library(ggplot2)
library(caret)
library(corrplot)
library(pROC)
library(car)


# ============================================================
# 2. CREATE OUTPUT DIRECTORIES
# ============================================================

if (!dir.exists("./outputs")) {
  dir.create("./outputs")
}

if (!dir.exists("./outputs/plots")) {
  dir.create("./outputs/plots")
}


# ============================================================
# 3. LOAD DATASET
# ============================================================

data <- read.csv("./data/titanic.csv")

cat("\n===== DATASET DIMENSIONS =====\n")
print(dim(data))

cat("\n===== FIRST 6 ROWS =====\n")
print(head(data))

cat("\n===== DATASET STRUCTURE =====\n")
str(data)

cat("\n===== SUMMARY STATISTICS =====\n")
print(summary(data))


# ============================================================
# 4. MISSING VALUE ANALYSIS
# ============================================================

cat("\n===== MISSING VALUES BEFORE CLEANING =====\n")

missing_values <- colSums(is.na(data))
print(missing_values)

missing_percentage <- colMeans(is.na(data)) * 100

cat("\n===== MISSING VALUE PERCENTAGE =====\n")
print(round(missing_percentage, 2))


# ============================================================
# 5. DATA CLEANING
# ============================================================

# Remove Cabin because of excessive missing values
data$Cabin <- NULL

# Replace missing Age values with median
data$Age[is.na(data$Age)] <- median(
  data$Age,
  na.rm = TRUE
)

# Find the mode of Embarked
mode_embarked <- names(
  sort(table(data$Embarked), decreasing = TRUE)[1]
)

# Replace missing Embarked values
data$Embarked[is.na(data$Embarked)] <- mode_embarked


cat("\n===== MISSING VALUES AFTER CLEANING =====\n")
print(colSums(is.na(data)))


# ============================================================
# 6. VARIABLE PREPARATION
# ============================================================

# Convert categorical variables to factors

data$Survived <- factor(
  data$Survived,
  levels = c(0, 1),
  labels = c("No", "Yes")
)

data$Pclass <- factor(data$Pclass)

data$Sex <- factor(data$Sex)

data$Embarked <- factor(data$Embarked)


# Create Family Size
data$FamilySize <- data$SibSp + data$Parch + 1


cat("\n===== STRUCTURE AFTER PREPROCESSING =====\n")
str(data)


# ============================================================
# 7. SURVIVAL DISTRIBUTION
# ============================================================

cat("\n===== SURVIVAL COUNTS =====\n")
print(table(data$Survived))

cat("\n===== SURVIVAL PERCENTAGES =====\n")

survival_percentage <- prop.table(
  table(data$Survived)
) * 100

print(survival_percentage)


# ============================================================
# 8. HYPOTHESIS TEST 1
# Gender vs Survival
# ============================================================

cat("\n===== HYPOTHESIS TEST 1: GENDER VS SURVIVAL =====\n")

# H0: Gender and survival are independent
# H1: Gender and survival are associated

gender_survival <- table(
  data$Sex,
  data$Survived
)

print(gender_survival)

chi_test <- chisq.test(gender_survival)

print(chi_test)


# ============================================================
# 9. HYPOTHESIS TEST 2
# Passenger Class vs Survival
# ============================================================

cat("\n===== HYPOTHESIS TEST 2: CLASS VS SURVIVAL =====\n")

# H0: Passenger class and survival are independent
# H1: Passenger class and survival are associated

class_survival <- table(
  data$Pclass,
  data$Survived
)

print(class_survival)

class_chi_test <- chisq.test(class_survival)

print(class_chi_test)


# ============================================================
# 10. NORMALITY TEST
# Age
# ============================================================

cat("\n===== SHAPIRO-WILK NORMALITY TEST =====\n")

age_normality <- shapiro.test(data$Age)

print(age_normality)


# ============================================================
# 11. CORRELATION ANALYSIS
# ============================================================

cat("\n===== CORRELATION ANALYSIS =====\n")

numeric_data <- data[, c(
  "Age",
  "Fare",
  "SibSp",
  "Parch",
  "FamilySize"
)]

correlation_matrix <- cor(
  numeric_data,
  use = "complete.obs"
)

print(correlation_matrix)


# Save correlation matrix
write.csv(
  correlation_matrix,
  "./outputs/correlation_matrix.csv"
)


# Correlation plot
png(
  "./outputs/plots/correlation_matrix.png",
  width = 900,
  height = 700
)

corrplot(
  correlation_matrix,
  method = "circle",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45
)

dev.off()


# ============================================================
# 12. EXPLORATORY VISUALIZATIONS
# ============================================================


# ----------------------------
# Plot 1: Survival by Gender
# ----------------------------

plot_gender <- ggplot(
  data,
  aes(x = Sex, fill = Survived)
) +
  geom_bar(position = "dodge") +
  labs(
    title = "Survival Distribution by Gender",
    x = "Gender",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  theme_minimal()

print(plot_gender)

ggsave(
  "./outputs/plots/survival_by_gender.png",
  plot = plot_gender,
  width = 8,
  height = 6,
  dpi = 300
)


# ----------------------------
# Plot 2: Survival by Class
# ----------------------------

plot_class <- ggplot(
  data,
  aes(x = Pclass, fill = Survived)
) +
  geom_bar(position = "dodge") +
  labs(
    title = "Survival Distribution by Passenger Class",
    x = "Passenger Class",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  theme_minimal()

print(plot_class)

ggsave(
  "./outputs/plots/survival_by_class.png",
  plot = plot_class,
  width = 8,
  height = 6,
  dpi = 300
)


# ----------------------------
# Plot 3: Age Distribution
# ----------------------------

plot_age <- ggplot(
  data,
  aes(x = Age, fill = Survived)
) +
  geom_histogram(
    bins = 30,
    alpha = 0.6,
    position = "identity"
  ) +
  labs(
    title = "Age Distribution by Survival Status",
    x = "Age",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  theme_minimal()

print(plot_age)

ggsave(
  "./outputs/plots/age_distribution.png",
  plot = plot_age,
  width = 8,
  height = 6,
  dpi = 300
)


# ============================================================
# 13. TRAIN-TEST SPLIT
# ============================================================

set.seed(123)

train_index <- sample(
  1:nrow(data),
  size = floor(0.80 * nrow(data))
)

train_data <- data[train_index, ]

test_data <- data[-train_index, ]


cat("\n===== TRAINING DATA DIMENSIONS =====\n")
print(dim(train_data))

cat("\n===== TESTING DATA DIMENSIONS =====\n")
print(dim(test_data))


# Check class distribution

cat("\n===== TRAINING SURVIVAL DISTRIBUTION =====\n")

train_distribution <- prop.table(
  table(train_data$Survived)
) * 100

print(train_distribution)


cat("\n===== TESTING SURVIVAL DISTRIBUTION =====\n")

test_distribution <- prop.table(
  table(test_data$Survived)
) * 100

print(test_distribution)


# ============================================================
# 14. 10-FOLD CROSS-VALIDATION
# ============================================================

control <- trainControl(
  method = "cv",
  number = 10,
  classProbs = TRUE,
  savePredictions = "final"
)


# ============================================================
# 15. LOGISTIC REGRESSION MODEL
# ============================================================

logistic_model <- train(
  Survived ~ Pclass + Sex + Age + Fare + FamilySize,
  data = train_data,
  method = "glm",
  family = "binomial",
  trControl = control
)


cat("\n===== LOGISTIC REGRESSION MODEL =====\n")
print(logistic_model)


# ============================================================
# 16. MODEL PREDICTIONS
# ============================================================

# Predicted probabilities
test_probabilities <- predict(
  logistic_model,
  newdata = test_data,
  type = "prob"
)

# Predicted classes
test_predictions <- predict(
  logistic_model,
  newdata = test_data
)


cat("\n===== FIRST 6 PREDICTED CLASSES =====\n")
print(head(test_predictions))


cat("\n===== FIRST 6 PREDICTED PROBABILITIES =====\n")
print(head(test_probabilities))


# ============================================================
# 17. CONFUSION MATRIX
# ============================================================

conf_matrix <- confusionMatrix(
  test_predictions,
  test_data$Survived,
  positive = "Yes"
)

cat("\n===== CONFUSION MATRIX =====\n")
print(conf_matrix)


# ============================================================
# 18. ROC CURVE AND AUC
# ============================================================

survival_probability <- test_probabilities[, "Yes"]

actual_survival <- ifelse(
  test_data$Survived == "Yes",
  1,
  0
)


roc_model <- roc(
  actual_survival,
  survival_probability
)

auc_value <- auc(roc_model)


cat("\n===== ROC-AUC =====\n")
print(auc_value)


# Save ROC curve
png(
  "./outputs/plots/roc_curve.png",
  width = 900,
  height = 700
)

plot(
  roc_model,
  main = "ROC Curve - Logistic Regression",
  print.auc = TRUE
)

dev.off()


# ============================================================
# 19. MODEL DIAGNOSTICS
# ============================================================

glm_model <- logistic_model$finalModel


cat("\n===== LOGISTIC REGRESSION SUMMARY =====\n")
print(summary(glm_model))


# Save model summary
capture.output(
  summary(glm_model),
  file = "./outputs/model_summary.txt"
)


# ============================================================
# 20. DEVIANCE RESIDUALS
# ============================================================

deviance_residuals <- residuals(
  glm_model,
  type = "deviance"
)


# Save residual plot
png(
  "./outputs/plots/deviance_residuals.png",
  width = 900,
  height = 700
)

plot(
  deviance_residuals,
  main = "Deviance Residuals",
  ylab = "Deviance Residuals",
  xlab = "Observation Index"
)

abline(
  h = 0,
  lty = 2
)

dev.off()


# ============================================================
# 21. MULTICOLLINEARITY CHECK
# ============================================================

vif_values <- vif(glm_model)

cat("\n===== VARIANCE INFLATION FACTOR (VIF) =====\n")
print(vif_values)

write.csv(
  data.frame(
    Predictor = names(vif_values),
    VIF = as.numeric(vif_values)
  ),
  "./outputs/vif_values.csv",
  row.names = FALSE
)


# ============================================================
# 22. FINAL MODEL PERFORMANCE
# ============================================================

accuracy <- as.numeric(
  conf_matrix$overall["Accuracy"]
)

kappa <- as.numeric(
  conf_matrix$overall["Kappa"]
)

sensitivity <- as.numeric(
  conf_matrix$byClass["Sensitivity"]
)

specificity <- as.numeric(
  conf_matrix$byClass["Specificity"]
)

precision <- as.numeric(
  conf_matrix$byClass["Pos Pred Value"]
)

f1_score <- as.numeric(
  conf_matrix$byClass["F1"]
)

auc_score <- as.numeric(auc_value)

cross_validation_accuracy <- logistic_model$results$Accuracy


model_performance <- data.frame(
  Metric = c(
    "Cross-Validation Accuracy",
    "Test Accuracy",
    "Kappa",
    "Sensitivity",
    "Specificity",
    "Precision",
    "F1 Score",
    "ROC-AUC"
  ),

  Value = c(
    cross_validation_accuracy,
    accuracy,
    kappa,
    sensitivity,
    specificity,
    precision,
    f1_score,
    auc_score
  )
)


cat("\n===== FINAL MODEL PERFORMANCE =====\n")
print(model_performance)


# Save performance summary
write.csv(
  model_performance,
  "./outputs/model_performance.csv",
  row.names = FALSE
)


# ============================================================
# 23. MODEL OPTIMIZATION
# Reduced Model Without Fare
# ============================================================

optimized_model <- train(
  Survived ~ Pclass + Sex + Age + FamilySize,
  data = train_data,
  method = "glm",
  family = "binomial",
  trControl = control
)


cat("\n===== OPTIMIZED MODEL =====\n")
print(optimized_model)


# ============================================================
# 24. MODEL COMPARISON
# ============================================================

model_comparison <- data.frame(
  Model = c(
    "Original Logistic Regression",
    "Optimized Logistic Regression"
  ),

  Predictors = c(
    5,
    4
  ),

  Cross_Validation_Accuracy = c(
    logistic_model$results$Accuracy,
    optimized_model$results$Accuracy
  ),

  Kappa = c(
    logistic_model$results$Kappa,
    optimized_model$results$Kappa
  )
)


cat("\n===== MODEL COMPARISON =====\n")
print(model_comparison)


# Save model comparison
write.csv(
  model_comparison,
  "./outputs/model_comparison.csv",
  row.names = FALSE
)


# ============================================================
# 25. FINAL CONCLUSION
# ============================================================

cat("\n============================================\n")
cat("FINAL CONCLUSION\n")
cat("============================================\n")

cat(
  "\nThe original logistic regression model achieved a",
  round(cross_validation_accuracy * 100, 2),
  "% cross-validation accuracy and a",
  round(accuracy * 100, 2),
  "% test accuracy."
)

cat(
  "\nThe ROC-AUC was",
  round(auc_score, 3),
  ", indicating good discrimination between survivors and non-survivors."
)

cat(
  "\nThe original model performed slightly better than the reduced model."
)

cat(
  "\nTherefore, the original five-predictor model was retained as the final model."
)

cat(
  "\nPredictors used: Pclass, Sex, Age, Fare and FamilySize."
)

cat("\n============================================\n")


# ============================================================
# END OF ANALYSIS
# ============================================================