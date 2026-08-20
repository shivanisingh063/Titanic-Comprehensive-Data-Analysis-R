# Titanic Statistical Analysis and Predictive Modeling using R

## Week 3 Internship Task

This project focuses on performing statistical analysis and predictive modeling using R with the Titanic Passenger Dataset.

The project covers the complete workflow from data cleaning and exploratory statistical analysis to hypothesis testing, predictive modeling, model diagnostics, optimization, and final evaluation.

---

## Project Objective

The main objective is to analyze factors associated with passenger survival and build a classification model that predicts whether a Titanic passenger survived.

The project includes:

- Data cleaning and preprocessing
- Missing-value analysis
- Exploratory statistical analysis
- Hypothesis testing
- Normality testing
- Correlation analysis
- Exploratory data visualization
- Train-test splitting
- 10-fold cross-validation
- Logistic regression
- Confusion matrix analysis
- ROC curve and AUC evaluation
- Residual diagnostics
- Multicollinearity analysis
- Model optimization and comparison

---

## Dataset

The project uses the publicly available Titanic Passenger Dataset.

### Dataset Information

| Item | Description |
|---|---|
| Dataset | Titanic Passenger Dataset |
| Observations | 891 |
| Target variable | Survived |
| Problem type | Binary Classification |
| Programming language | R |

### Main Variables

| Variable | Description |
|---|---|
| PassengerId | Unique passenger identifier |
| Survived | Survival status |
| Pclass | Passenger class |
| Name | Passenger name |
| Sex | Passenger gender |
| Age | Passenger age |
| SibSp | Number of siblings/spouses aboard |
| Parch | Number of parents/children aboard |
| Ticket | Ticket number |
| Fare | Passenger fare |
| Embarked | Port of embarkation |
| FamilySize | Derived family-size feature |

---

## Technologies and R Packages

- R
- VS Code
- dplyr
- ggplot2
- caret
- corrplot
- pROC
- car

---

# 1. Data Preprocessing

The dataset was first inspected for its structure, summary statistics, and missing values.

### Missing Value Handling

The following preprocessing steps were performed:

- `Cabin` was removed because it contained a large proportion of missing values.
- Missing `Age` values were replaced using median imputation.
- Missing `Embarked` values were replaced using mode imputation.
- Categorical variables were converted into factors.
- A new `FamilySize` feature was created.

### Feature Engineering

The following feature was created:

```r
FamilySize = SibSp + Parch + 1
```

`FamilySize` represents the total number of family members travelling with the passenger, including the passenger themselves.

Correlation analysis showed strong relationships between `FamilySize` and its component variables. Therefore, `SibSp` and `Parch` were not included in the final logistic regression model.

---

# 2. Exploratory Statistical Analysis

## 2.1 Survival Distribution

The survival distribution was:

| Survival Status | Percentage |
|---|---:|
| Did not survive | 61.62% |
| Survived | 38.38% |

This shows that the dataset contains both classes in sufficient proportions for binary classification.

---

## 2.2 Hypothesis Test: Gender vs Survival

### Research Question

Is passenger gender significantly associated with survival?

### Hypotheses

**H₀:** Gender and survival are independent.

**H₁:** Gender and survival are significantly associated.

A Chi-square test of independence was performed.

### Result

| Statistic | Value |
|---|---:|
| Chi-square | 260.72 |
| Degrees of freedom | 1 |
| p-value | < 2.2 × 10⁻¹⁶ |

### Conclusion

Since the p-value is less than 0.05, the null hypothesis is rejected.

There is a statistically significant association between passenger gender and survival.

---

## 2.3 Hypothesis Test: Passenger Class vs Survival

### Research Question

Is passenger class significantly associated with survival?

### Hypotheses

**H₀:** Passenger class and survival are independent.

**H₁:** Passenger class and survival are significantly associated.

A Chi-square test of independence was performed.

### Result

| Statistic | Value |
|---|---:|
| Chi-square | 102.89 |
| Degrees of freedom | 2 |
| p-value | < 2.2 × 10⁻¹⁶ |

### Conclusion

Since the p-value is less than 0.05, the null hypothesis is rejected.

There is a statistically significant association between passenger class and survival.

---

## 2.4 Normality Test for Age

A Shapiro-Wilk test was used to determine whether the `Age` variable followed a normal distribution.

### Result

| Statistic | Value |
|---|---:|
| W | 0.9541 |
| p-value | 4.651 × 10⁻¹⁶ |

### Conclusion

Since the p-value is less than 0.05, the null hypothesis of normality is rejected.

Therefore, the Age variable does not follow a normal distribution.

---

# 3. Correlation Analysis

Pearson correlation was calculated for the numerical variables:

- Age
- Fare
- SibSp
- Parch
- FamilySize

### Important Correlations

| Variable Pair | Correlation |
|---|---:|
| SibSp – FamilySize | 0.891 |
| Parch – FamilySize | 0.783 |
| SibSp – Parch | 0.415 |
| Age – FamilySize | -0.246 |
| Age – Fare | 0.097 |
| Fare – FamilySize | 0.217 |

### Interpretation

The strongest relationship was between `SibSp` and `FamilySize`, with a correlation of 0.891.

The correlation between `Parch` and `FamilySize` was also strong at 0.783.

Because `FamilySize` was directly derived from `SibSp` and `Parch`, including all three variables in the same model could introduce redundancy. Therefore, `SibSp` and `Parch` were excluded from the final logistic regression model.

---

# 4. Exploratory Visualizations

The project includes the following visualizations:

1. Survival Distribution by Gender
2. Survival Distribution by Passenger Class
3. Age Distribution by Survival Status
4. Correlation Matrix
5. ROC Curve
6. Deviance Residual Plot

The generated plots are stored in:

```text
outputs/plots/
```

---

# 5. Predictive Modeling

## 5.1 Problem Definition

The target variable is:

```text
Survived
```

with two possible classes:

```text
No
Yes
```

Therefore, this is a **binary classification problem**.

---

## 5.2 Train-Test Split

The dataset was divided into training and testing sets using an 80:20 split.

| Dataset | Observations |
|---|---:|
| Training | 712 |
| Testing | 179 |
| Total | 891 |

A fixed random seed of `123` was used to make the split reproducible.

### Class Distribution

| Dataset | No | Yes |
|---|---:|---:|
| Training | 61.66% | 38.34% |
| Testing | 61.45% | 38.55% |

The similar proportions indicate that the split maintained a comparable class distribution.

---

# 6. 10-Fold Cross-Validation

10-fold cross-validation was used during model training.

The training data were divided into ten folds, allowing the model to be trained and validated across different subsets of the training data.

This provides a more reliable estimate of model performance and reduces dependence on a single validation split.

---

# 7. Logistic Regression

Logistic Regression was selected because the target variable is binary.

The final model used the following predictors:

```text
Pclass + Sex + Age + Fare + FamilySize
```

The model was trained using 10-fold cross-validation.

### Cross-Validation Results

| Metric | Value |
|---|---:|
| Accuracy | 79.63% |
| Kappa | 0.5621 |

The cross-validation accuracy indicates that the model correctly classified approximately 80% of the observations during validation.

---

# 8. Model Predictions

The trained model was used to generate:

- Predicted survival classes
- Predicted probability of survival
- Predicted probability of non-survival

The probability output allows the model's confidence in each prediction to be examined.

---

# 9. Confusion Matrix

The model was evaluated on the independent test dataset.

### Confusion Matrix

| | Actual No | Actual Yes |
|---|---:|---:|
| Predicted No | 97 | 24 |
| Predicted Yes | 13 | 45 |

### Interpretation

- True Negatives = 97
- False Negatives = 24
- False Positives = 13
- True Positives = 45

The model correctly classified 97 passengers who did not survive and 45 passengers who survived.

---

# 10. Model Performance

The final model achieved the following results:

| Metric | Result |
|---|---:|
| Cross-Validation Accuracy | 79.63% |
| Test Accuracy | 79.33% |
| Kappa | 0.5503 |
| Sensitivity | 65.22% |
| Specificity | 88.18% |
| Precision | 77.59% |
| F1 Score | 70.87% |
| ROC-AUC | 0.861 |

### Interpretation

The test accuracy of 79.33% is very close to the cross-validation accuracy of 79.63%.

This indicates that the model generalizes reasonably well to unseen observations.

The specificity of 88.18% indicates that the model is particularly effective at identifying passengers who did not survive.

The sensitivity of 65.22% indicates that the model correctly identifies approximately two-thirds of the passengers who survived.

---

# 11. ROC Curve and AUC

The ROC curve was used to evaluate the model's ability to distinguish between survivors and non-survivors across different classification thresholds.

### ROC-AUC

```text
0.861
```

An AUC of 0.861 indicates good discriminatory ability.

The ROC curve is available in:

```text
outputs/plots/roc_curve.png
```

---

# 12. Model Diagnostics

## 12.1 Logistic Regression Coefficients

The fitted model showed statistically significant predictors at the 5% significance level:

- Pclass 2
- Pclass 3
- Sex
- Age
- FamilySize

`Fare` was not statistically significant individually, with:

```text
p-value = 0.2263
```

However, statistical significance of an individual coefficient was not the only criterion used for model selection. Predictive performance was also considered.

---

## 12.2 Residual Diagnostics

Deviance residuals were examined to identify potential patterns and poorly fitted observations.

The residual plot showed observations distributed around the zero reference line without a strong systematic pattern.

Some observations had relatively large residual values, indicating cases that were more difficult for the model to predict.

---

## 12.3 Multicollinearity Analysis

Variance Inflation Factor (VIF) was used to evaluate multicollinearity among predictors.

### VIF Results

| Predictor | VIF |
|---|---:|
| Pclass2 | 1.866 |
| Pclass3 | 2.490 |
| Sexmale | 1.205 |
| Age | 1.274 |
| Fare | 1.516 |
| FamilySize | 1.268 |

All VIF values are below 5.

Therefore, there is no evidence of problematic multicollinearity among the predictors in the final model.

---

# 13. Model Optimization

An optimized model was created by removing `Fare`, because its individual coefficient was not statistically significant.

### Model Comparison

| Model | Predictors | CV Accuracy | Kappa |
|---|---:|---:|---:|
| Original Logistic Regression | 5 | **79.63%** | **0.5621** |
| Optimized Logistic Regression | 4 | 79.21% | 0.5566 |

### Decision

Removing `Fare` slightly reduced both cross-validation accuracy and Kappa.

Therefore, the original five-predictor model was retained as the final model.

### Final Predictors

```text
Pclass
Sex
Age
Fare
FamilySize
```

---

# 14. Final Model

The final model is:

```text
Logistic Regression
```

with:

```text
Pclass + Sex + Age + Fare + FamilySize
```

### Final Performance

- Cross-validation accuracy: **79.63%**
- Test accuracy: **79.33%**
- F1 Score: **70.87%**
- ROC-AUC: **0.861**
- Specificity: **88.18%**
- Sensitivity: **65.22%**

---

# 15. Strengths of the Analysis

The project has several strengths:

- Uses formal statistical hypothesis testing.
- Includes missing-value analysis and preprocessing.
- Performs normality and correlation analysis.
- Uses an independent test dataset.
- Uses 10-fold cross-validation.
- Evaluates multiple classification metrics.
- Includes ROC-AUC analysis.
- Includes residual diagnostics.
- Checks multicollinearity using VIF.
- Performs model optimization and comparison.
- Uses a reproducible random seed.

---

# 16. Potential Improvements

The model can be improved in several ways:

### Advanced Classification Algorithms

Future work could compare Logistic Regression with:

- Decision Tree
- Random Forest
- Support Vector Machine
- Gradient Boosting

### Feature Engineering

Additional features could be created from:

- Passenger titles
- Ticket information
- Family groups
- Cabin information
- More detailed family relationships

### Hyperparameter Tuning

More advanced models could be optimized using grid search or other hyperparameter tuning approaches.

### Repeated Cross-Validation

Repeated cross-validation could provide a more robust estimate of model performance.

### Threshold Optimization

The classification threshold could be adjusted depending on whether higher sensitivity or higher specificity is more important.

---

# 17. Project Structure

```text
Titanic-Statistical-Analysis-R/
│
├── data/
│   └── titanic.csv
│
├── scripts/
│   └── analysis_model.R
│
├── outputs/
│   ├── correlation_matrix.csv
│   ├── model_comparison.csv
│   ├── model_performance.csv
│   ├── model_summary.txt
│   ├── vif_values.csv
│   │
│   └── plots/
│       ├── age_distribution.png
│       ├── correlation_matrix.png
│       ├── deviance_residuals.png
│       ├── roc_curve.png
│       ├── survival_by_class.png
│       └── survival_by_gender.png
│
├── Week_3_Titanic_Statistical_Analysis_and_Predictive_Modeling_R.docx
│
└── README.md
```

---

# 18. How to Run the Project

### Clone the repository

```bash
git clone https://github.com/shivanisingh063/Titanic-Statistical-Analysis-R.git
```

### Open the project

Open the project folder in VS Code.

### Run the R script

Open:

```text
scripts/analysis_model.R
```

Run the complete script.

The script automatically:

1. Loads the dataset
2. Checks missing values
3. Cleans the data
4. Performs statistical analysis
5. Performs hypothesis testing
6. Creates visualizations
7. Splits the dataset
8. Performs 10-fold cross-validation
9. Trains the logistic regression model
10. Evaluates the model
11. Performs diagnostics
12. Performs model optimization
13. Saves output files and plots

---

# 19. Output Files

The project generates:

```text
outputs/correlation_matrix.csv
outputs/model_comparison.csv
outputs/model_performance.csv
outputs/model_summary.txt
outputs/vif_values.csv
```

and the following plots:

```text
outputs/plots/age_distribution.png
outputs/plots/correlation_matrix.png
outputs/plots/deviance_residuals.png
outputs/plots/roc_curve.png
outputs/plots/survival_by_class.png
outputs/plots/survival_by_gender.png
```

The complete documentation is available in:

```text
Week_3_Titanic_Statistical_Analysis_and_Predictive_Modeling_R.docx
```

---

# 20. Conclusion

This project demonstrates a complete statistical analysis and predictive modeling workflow using R.

The analysis found statistically significant associations between survival and passenger gender, as well as passenger class. The Age variable was found not to follow a normal distribution, and correlation analysis identified strong relationships between FamilySize and its component variables.

A Logistic Regression model was developed using Pclass, Sex, Age, Fare, and FamilySize.

The final model achieved:

```text
Cross-Validation Accuracy = 79.63%
Test Accuracy = 79.33%
ROC-AUC = 0.861
```

The model demonstrated good discriminatory performance while remaining interpretable.

An optimization experiment showed that removing Fare slightly reduced predictive performance, so the original five-predictor model was retained as the final model.

---

## Internship Task

**Week 3: Statistical Analysis and Predictive Modeling using R**

This project was completed as part of a data analytics/data science internship task.
