# Titanic Data Visualization and Insight Communication Using R

## Project Overview

This project focuses on analyzing the Titanic passenger dataset using R programming and data visualization techniques. The objective is to explore patterns and relationships related to passenger survival and communicate insights through meaningful visualizations.

The analysis uses R visualization libraries, especially **ggplot2**, to create charts that help understand how factors such as gender, passenger class, age, fare, and family size influenced survival outcomes.

## Dataset

The dataset used in this project is the publicly available Titanic passenger dataset.

It contains information about:

- Passenger survival status
- Passenger class
- Gender
- Age
- Ticket fare
- Family information
- Embarkation details

## Tools and Technologies

- R Programming
- RStudio
- ggplot2
- dplyr
- R Markdown

## Visualizations Created

The project includes:

1. Survival by Gender
2. Survival by Passenger Class
3. Age Distribution
4. Age vs Fare Relationship
5. Fare Distribution
6. Survival Rate by Passenger Class
7. Survival Rate by Age Group
8. Family Size and Survival
9. Gender Distribution Across Passenger Classes

## Key Insights

- Female passengers had significantly higher survival rates compared to male passengers.
- First-class passengers had better survival chances compared to lower classes.
- Most passengers were young and middle-aged adults.
- Fare distribution was highly skewed, with most passengers paying lower fares.
- Family size showed an association with survival outcomes.

## Project Structure

```text
Titanic_Data_Visualization/
│
├── data/
│   └── titanic.csv
│       └── Raw Titanic passenger dataset used for analysis
│
├── graphs/
│   ├── 01_survival_by_gender.png
│   ├── 02_survival_by_class.png
│   ├── 03_age_distribution.png
│   ├── 04_age_vs_fare.png
│   ├── 05_fare_distribution.png
│   ├── 06_survival_rate_by_class.png
│   ├── 07_survival_rate_by_age_group.png
│   ├── 08_family_size_survival.png
│   └── 09_gender_and_passenger_class.png
│       └── Generated visualization outputs
│
├── R/
│   └── visualization_analysis.R
│       └── R script containing data preparation and visualization code
│
├── Titanic_Data_Visualization_Report.Rmd
│   └── R Markdown source file used to generate the report
│
├── Titanic_Data_Visualization_Report.docx
│   └── Final documented report with graphs, code, and interpretations
│
└── Titanic_Data_Visualization.Rproj
    └── RStudio project file
```

## Skills Demonstrated

- Data cleaning and preprocessing using R
- Exploratory Data Analysis (EDA)
- Data visualization using ggplot2
- Statistical summarization using dplyr
- Insight communication through reports
- Creating reproducible analysis using R Markdown


## Conclusion

This project demonstrates how R-based visualization techniques can transform raw datasets into meaningful insights. The analysis highlights the importance of selecting appropriate visualizations to communicate findings effectively to both technical and non-technical audiences.