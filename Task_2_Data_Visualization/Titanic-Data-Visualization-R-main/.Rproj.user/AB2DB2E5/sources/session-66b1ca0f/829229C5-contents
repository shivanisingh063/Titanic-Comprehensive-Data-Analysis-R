# ============================================================
# Data Visualization and Insight Communication Using R
# Titanic Dataset Analysis
# ============================================================

# Student: Shivani 
# Dataset: Titanic Passenger Dataset
# Tool: R / RStudio
# Visualization Library: ggplot2

# Load required libraries
library(ggplot2)
library(dplyr)

# ============================================================
# CUSTOM VISUALIZATION THEME
# ============================================================

custom_theme <- theme_minimal() +
  theme(
    plot.title = element_text(
      size = 16,
      face = "bold",
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5
    ),
    axis.title = element_text(
      size = 12,
      face = "bold"
    ),
    axis.text = element_text(
      size = 10
    ),
    legend.title = element_text(
      size = 11,
      face = "bold"
    ),
    legend.text = element_text(
      size = 10
    )
  )
# Load Titanic dataset
titanic <- read.csv("data/titanic.csv")

# Display first six rows
head(titanic)
# ============================================================
# DATA OVERVIEW
# ============================================================

# Check the structure of the dataset
str(titanic)

# Check the number of rows and columns
dim(titanic)

# Get summary statistics
summary(titanic)

# Check missing values in each column
colSums(is.na(titanic))
# ============================================================
# DATA PREPARATION
# ============================================================

# Convert Survived into meaningful labels
titanic$Survived <- factor(
  titanic$Survived,
  levels = c(0, 1),
  labels = c("No", "Yes")
)

# Convert Passenger Class into a categorical variable
titanic$Pclass <- factor(titanic$Pclass)

# Convert Sex into a categorical variable
titanic$Sex <- factor(titanic$Sex)

# Create age groups
titanic$AgeGroup <- cut(
  titanic$Age,
  breaks = c(0, 12, 18, 35, 60, Inf),
  labels = c(
    "Child",
    "Teenager",
    "Young Adult",
    "Adult",
    "Senior"
  )
)

# Create family size
titanic$FamilySize <- titanic$SibSp + titanic$Parch + 1

# Check the updated dataset
head(titanic)

# ============================================================
# VISUALIZATION 1: SURVIVAL BY GENDER
# ============================================================

plot1 <- ggplot(titanic, aes(x = Sex, fill = Survived)) +
  geom_bar(position = "dodge") +
  labs(
    title = "Survival of Titanic Passengers by Gender",
    x = "Gender",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  custom_theme

# Display the graph
plot1

# Save the graph
ggsave(
  "graphs/01_survival_by_gender.png",
  plot = plot1,
  width = 8,
  height = 6,
  dpi = 300
)

# ============================================================
# VISUALIZATION 2: SURVIVAL BY PASSENGER CLASS
# ============================================================

plot2 <- ggplot(titanic, aes(x = Pclass, fill = Survived)) +
  geom_bar(position = "dodge") +
  labs(
    title = "Survival of Titanic Passengers by Passenger Class",
    x = "Passenger Class",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  custom_theme

# Display the graph
plot2

# Save the graph
ggsave(
  "graphs/02_survival_by_class.png",
  plot = plot2,
  width = 8,
  height = 6,
  dpi = 300
)

# ============================================================
# VISUALIZATION 3: AGE DISTRIBUTION
# ============================================================

plot3 <- ggplot(titanic, aes(x = Age)) +
  geom_histogram(
    bins = 30,
    fill = "steelblue",
    color = "white",
    na.rm = TRUE
  ) +
  labs(
    title = "Age Distribution of Titanic Passengers",
    x = "Age",
    y = "Number of Passengers"
  ) +
  custom_theme

# Display the graph
plot3

# Save the graph
ggsave(
  "graphs/03_age_distribution.png",
  plot = plot3,
  width = 8,
  height = 6,
  dpi = 300
)
# ============================================================
# VISUALIZATION 4: AGE VS FARE
# ============================================================

plot4 <- ggplot(
  titanic,
  aes(x = Age, y = Fare, color = Survived)
) +
  geom_point(
    alpha = 0.6,
    na.rm = TRUE
  ) +
  labs(
    title = "Relationship Between Age and Fare",
    x = "Age",
    y = "Fare",
    color = "Survived"
  ) +
  custom_theme

# Display the graph
plot4

# Save the graph
ggsave(
  "graphs/04_age_vs_fare.png",
  plot = plot4,
  width = 8,
  height = 6,
  dpi = 300
)

# ============================================================
# VISUALIZATION 5: FARE DISTRIBUTION
# ============================================================

plot5 <- ggplot(titanic, aes(x = Fare)) +
  geom_histogram(
    bins = 40,
    fill = "darkgreen",
    color = "white",
    na.rm = TRUE
  ) +
  labs(
    title = "Distribution of Titanic Passenger Fares",
    x = "Fare",
    y = "Number of Passengers"
  ) +
  custom_theme

# Display the graph
plot5

# Save the graph
ggsave(
  "graphs/05_fare_distribution.png",
  plot = plot5,
  width = 8,
  height = 6,
  dpi = 300
)
# ============================================================
# VISUALIZATION 6: SURVIVAL RATE BY PASSENGER CLASS
# ============================================================

survival_rate <- titanic %>%
  group_by(Pclass) %>%
  summarise(
    Survival_Rate = mean(Survived == "Yes", na.rm = TRUE) * 100
  )

plot6 <- ggplot(
  survival_rate,
  aes(x = Pclass, y = Survival_Rate)
) +
  geom_col() +
  labs(
    title = "Survival Rate by Passenger Class",
    x = "Passenger Class",
    y = "Survival Rate (%)"
  ) +
  custom_theme

# Display the graph
plot6

# Save the graph
ggsave(
  "graphs/06_survival_rate_by_class.png",
  plot = plot6,
  width = 8,
  height = 6,
  dpi = 300
)

# ============================================================
# VISUALIZATION 7: SURVIVAL RATE BY AGE GROUP
# ============================================================

age_survival <- titanic %>%
  filter(!is.na(AgeGroup)) %>%
  group_by(AgeGroup) %>%
  summarise(
    Survival_Rate = mean(Survived == "Yes") * 100
  )

plot7 <- ggplot(
  age_survival,
  aes(x = AgeGroup, y = Survival_Rate)
) +
  geom_col() +
  labs(
    title = "Survival Rate by Age Group",
    x = "Age Group",
    y = "Survival Rate (%)"
  ) +
  custom_theme

# Display the graph
plot7

# Save the graph
ggsave(
  "graphs/07_survival_rate_by_age_group.png",
  plot = plot7,
  width = 8,
  height = 6,
  dpi = 300
)

# ============================================================
# VISUALIZATION 8: FAMILY SIZE AND SURVIVAL
# ============================================================

plot8 <- ggplot(
  titanic,
  aes(x = FamilySize, fill = Survived)
) +
  geom_bar(position = "dodge") +
  labs(
    title = "Family Size and Passenger Survival",
    x = "Family Size",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  custom_theme

# Display the graph
plot8

# Save the graph
ggsave(
  "graphs/08_family_size_survival.png",
  plot = plot8,
  width = 8,
  height = 6,
  dpi = 300
)

# ============================================================
# VISUALIZATION 9: GENDER AND PASSENGER CLASS
# ============================================================

plot9 <- ggplot(
  titanic,
  aes(x = Pclass, fill = Sex)
) +
  geom_bar(position = "dodge") +
  labs(
    title = "Passenger Distribution by Class and Gender",
    x = "Passenger Class",
    y = "Number of Passengers",
    fill = "Gender"
  ) +
  custom_theme

# Display the graph
plot9

# Save the graph
ggsave(
  "graphs/09_gender_and_passenger_class.png",
  plot = plot9,
  width = 8,
  height = 6,
  dpi = 300
)

# ============================================================
# KEY STATISTICS
# ============================================================

# Overall survival rate
overall_survival <- mean(titanic$Survived == "Yes") * 100

overall_survival

# Survival rate by gender

gender_survival <- titanic %>%
  group_by(Sex) %>%
  summarise(
    Survival_Rate = mean(Survived == "Yes") * 100
  )

gender_survival

# Survival rate by passenger class

class_survival <- titanic %>%
  group_by(Pclass) %>%
  summarise(
    Survival_Rate = mean(Survived == "Yes") * 100
  )

class_survival

# Average passenger age

average_age <- mean(titanic$Age, na.rm = TRUE)

average_age

# Average passenger fare

average_fare <- mean(titanic$Fare, na.rm = TRUE)

average_fare
# Survival rate by family size

family_survival <- titanic %>%
  group_by(FamilySize) %>%
  summarise(
    Survival_Rate = mean(Survived == "Yes") * 100,
    Passenger_Count = n()
  )

family_survival