# Titanic Comprehensive Data Analysis using R

## Overview

This repository presents a comprehensive end-to-end analysis of the **Titanic Passenger Dataset** using R. It integrates the work completed across four internship tasks into one consolidated project covering data cleaning, exploratory data analysis, visualization, statistical analysis, and predictive modeling.

The objective of the project is to demonstrate how raw passenger data can be transformed into meaningful insights and then used to build and evaluate a binary classification model for Titanic survival prediction.

## Project Objectives

- Inspect and understand the Titanic passenger dataset.
- Clean and preprocess missing and inconsistent data.
- Detect potential numerical outliers using the IQR method.
- Encode categorical variables and normalize selected numerical variables.
- Perform exploratory data analysis using R.
- Create meaningful visualizations for technical and non-technical audiences.
- Conduct statistical hypothesis testing.
- Analyze correlations between numerical variables.
- Engineer the `FamilySize` feature.
- Build a logistic regression model for survival prediction.
- Evaluate the model using cross-validation and multiple performance metrics.
- Perform model diagnostics and optimization.
- Present the complete analysis in a professional final report.

## Dataset

The project uses the publicly available **Titanic Passenger Dataset** containing:

- **891 passenger observations**
- **12 original variables**
- Binary target variable: `Survived`

### Main Variables

| Variable | Description |
|---|---|
| `PassengerId` | Unique passenger identifier |
| `Survived` | Survival status |
| `Pclass` | Passenger class |
| `Name` | Passenger name |
| `Sex` | Passenger sex |
| `Age` | Passenger age |
| `SibSp` | Number of siblings/spouses aboard |
| `Parch` | Number of parents/children aboard |
| `Ticket` | Ticket identifier |
| `Fare` | Passenger fare |
| `Cabin` | Cabin information |
| `Embarked` | Port of embarkation |

Dataset source:

Data Science Dojo Titanic Dataset  
https://raw.githubusercontent.com/datasciencedojo/datasets/master/titanic.csv

## Project Structure

```text
Titanic-Comprehensive-Data-Analysis-R/
│
├── Task_1_Data_Cleaning/
│   └── Titanic-Data-Cleaning-R-main/
│       ├── README.md
│       ├── titanic.csv
│       ├── titanic_cleaned.csv
│       ├── titanic_analysis.R
│       └── screenshot/
│
├── Task_2_Data_Visualization/
│   └── Titanic-Data-Visualization-R-main/
│       ├── README.md
│       ├── data/
│       ├── graphs/
│       ├── R/
│       ├── Titanic_Data_Visualization_Report.docx
│       └── Titanic_Data_Visualization_Report.Rmd
│
├── Task_3_Statistical_Analysis/
│   └── Titanic-Statistical-Analysis-R-main/
│       ├── README.md
│       ├── data/
│       ├── outputs/
│       ├── scripts/
│       └── Week_3_Titanic_Statistical_Analysis_and_Predictive_Modeling_R.docx
│
└── Task_4_Final_Report/
    └── Task_4_Titanic_Comprehensive_Data_Analysis_Report.docx
```

## Task 1 — Data Cleaning and Preliminary Analysis

The first stage focused on preparing the raw Titanic dataset for further analysis.

### Data Cleaning

Missing values were identified and treated as follows:

| Variable | Missing Values | Treatment |
|---|---:|---|
| Age | 177 | Median imputation |
| Cabin | 687 | Removed |
| Embarked | 2 | Mode imputation |

The median age used for imputation was **28 years**.

Potential outliers were identified using the Interquartile Range (IQR) method:

- Age: 66 potential outliers
- Fare: 116 potential outliers
- SibSp: 46 potential outliers
- Parch: 213 potential outliers

The detected observations were retained when they could reasonably represent legitimate passenger characteristics.

### Preprocessing

- Converted categorical variables to factors.
- Encoded `Sex` and `Embarked` using dummy variables.
- Applied Z-score normalization to `Age`, `SibSp`, `Parch`, and `Fare`.
- Generated descriptive statistics and correlation analysis.

## Task 2 — Data Visualization and Insight Communication

The second stage focused on communicating patterns through visualizations created with R.

The analysis included:

- Survival by gender
- Survival by passenger class
- Age distribution
- Age versus fare relationship
- Fare distribution
- Survival rate by passenger class
- Survival rate by age group
- Family size and survival
- Gender and passenger class distribution

### Key Visualization Findings

- Female passengers had a substantially higher survival rate than male passengers.
- First-class passengers had the highest survival rate.
- Third-class passengers had the lowest survival rate.
- Most passengers were young or middle-aged adults.
- Passenger fares were strongly right-skewed.
- Children showed a relatively high survival rate.
- Smaller family groups generally showed more favorable survival outcomes.

## Task 3 — Statistical Analysis and Predictive Modeling

The third stage extended the analysis into formal statistical testing and predictive modeling.

### Statistical Tests

#### Gender and Survival

A Chi-square test of independence produced:

- Chi-square = **260.72**
- Degrees of freedom = **1**
- p-value < **2.2 × 10⁻¹⁶**

The null hypothesis was rejected, indicating a statistically significant association between gender and survival.

#### Passenger Class and Survival

- Chi-square = **102.89**
- Degrees of freedom = **2**
- p-value < **2.2 × 10⁻¹⁶**

The null hypothesis was rejected, indicating a statistically significant association between passenger class and survival.

#### Age Normality

The Shapiro-Wilk test produced:

- W = **0.9541**
- p-value = **4.651 × 10⁻¹⁶**

The null hypothesis of normality was rejected, indicating that Age was not normally distributed.

### Feature Engineering

A `FamilySize` variable was created:

```r
FamilySize = SibSp + Parch + 1
```

Because `FamilySize` was strongly correlated with its component variables, `SibSp` and `Parch` were excluded from the final logistic regression model.

### Predictive Model

Logistic regression was selected because `Survived` is a binary target.

Final model:

```r
Survived ~ Pclass + Sex + Age + Fare + FamilySize
```

An 80/20 train-test split was used with a fixed random seed of 123, followed by 10-fold cross-validation.

## Model Performance

The final logistic regression model achieved:

| Metric | Result |
|---|---:|
| Cross-validation accuracy | **79.63%** |
| Test accuracy | **79.33%** |
| Kappa | **0.5503** |
| Sensitivity / Recall | **65.22%** |
| Specificity | **88.18%** |
| Precision | **77.59%** |
| F1 Score | **70.87%** |
| ROC-AUC | **0.861** |

The close agreement between cross-validation accuracy and test accuracy suggests reasonable generalization to unseen observations.

The ROC-AUC of **0.861** indicates good discrimination between survivors and non-survivors.

## Model Diagnostics

The final model was evaluated using:

- Logistic regression coefficient significance
- Deviance residual diagnostics
- Variance Inflation Factor (VIF)
- ROC curve and AUC
- Confusion matrix
- Comparison of original and optimized models

All VIF values were below 5, indicating no problematic multicollinearity.

## Model Optimization

An alternative model was created by removing `Fare` because its individual logistic-regression coefficient was not statistically significant.

| Model | Predictors | CV Accuracy | Kappa |
|---|---:|---:|---:|
| Original Logistic Regression | 5 | **79.63%** | **0.5621** |
| Optimized Logistic Regression | 4 | 79.21% | 0.5566 |

Removing `Fare` slightly reduced predictive performance. Therefore, the original five-predictor model was retained as the final model.

## Major Integrated Findings

The complete four-stage analysis produced several consistent findings:

1. Approximately **38.38%** of passengers survived.
2. Female passengers had an observed survival rate of **74.2%**, compared with **18.9%** for males.
3. First-class passengers had a survival rate of **62.96%**.
4. Second-class passengers had a survival rate of **47.28%**.
5. Third-class passengers had a survival rate of **24.24%**.
6. Gender and passenger class were both statistically significantly associated with survival.
7. Age was not normally distributed.
8. Fare had a strong right-skewed distribution.
9. FamilySize provided useful information for survival prediction.
10. The final logistic regression model achieved **79.33% test accuracy** and **0.861 ROC-AUC**.

## Technologies Used

- **R**
- **R 4.6.1**
- **Visual Studio Code**
- **RStudio**
- **tidyverse**
- **dplyr**
- **ggplot2**
- **knitr**
- Logistic Regression
- Chi-square Test
- Shapiro-Wilk Test
- Pearson Correlation
- 10-Fold Cross-Validation
- ROC-AUC
- Confusion Matrix
- VIF Analysis

## Key Learning Outcomes

This project provided practical experience with the complete data-analysis lifecycle:

- Data inspection
- Data cleaning
- Missing-value treatment
- Outlier detection
- Categorical encoding
- Numerical normalization
- Exploratory data analysis
- Data visualization
- Statistical hypothesis testing
- Feature engineering
- Classification modeling
- Cross-validation
- Model evaluation
- Model diagnostics
- Model optimization
- Technical reporting and data communication

## Future Scope

The project can be extended by:

- Comparing Logistic Regression with Decision Tree, Random Forest, SVM, and Gradient Boosting.
- Performing additional feature engineering using passenger titles, ticket information, and family groups.
- Exploring recoverable cabin-related information.
- Performing hyperparameter tuning.
- Applying class-weighting or resampling strategies if improved survivor recall is required.
- Using repeated cross-validation for more robust performance estimates.
- Investigating interactions between gender, passenger class, age, and family size.

## Final Report

The complete consolidated report is available in:

```text
Task_4_Final_Report/
└── Task_4_Titanic_Comprehensive_Data_Analysis_Report.docx
```

The report integrates all four stages of the project and includes methodology, analysis, visualizations, statistical results, predictive modeling, diagnostics, challenges, lessons learned, recommendations, and annotated R code.

## Conclusion

This project demonstrates a complete and reproducible data-analysis workflow using R. Starting from raw Titanic passenger data, the analysis progressed through data cleaning, visualization, statistical testing, and predictive modeling.

The findings consistently identified gender and passenger class as important factors associated with survival. The final logistic regression model provided a strong and interpretable baseline, achieving **79.33% test accuracy** and an **ROC-AUC of 0.861**.

The project highlights the importance of combining data preparation, exploratory analysis, statistical reasoning, predictive modeling, validation, and clear communication to produce meaningful data-driven insights.

---

**Author:** Shivani  
**Project:** Titanic Comprehensive Data Analysis using R  
**Final Task:** Task 4 — Comprehensive Data Analysis Reporting and Presentation
