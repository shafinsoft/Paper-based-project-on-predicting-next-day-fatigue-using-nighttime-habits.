# Predicting Next-Day Fatigue from Nighttime Habits

<p align="center">
  <img src="assets/project-overview.png" alt="Project Overview" width="100%">
</p>

<p align="center">
  <b>Data Science Project | R Programming | Exploratory Data Analysis</b>
</p>

## 📌 Project Overview

This project explores the relationship between nighttime habits, sleep patterns, and next-day fatigue.

Using a sleep and screen-time dataset, we analyzed how bedtime phone usage, sleep duration, sleep latency, evening caffeine intake, physical activity, and other lifestyle factors are associated with next-day fatigue.

The project follows a complete introductory Data Science workflow, including data understanding, exploratory data analysis, data preprocessing, data splitting, and statistical analysis.

## 🎯 Objectives

- Understand the dataset structure and variables.
- Explore data distributions using visualizations.
- Identify and handle missing values.
- Detect and correct invalid data entries.
- Remove duplicate records.
- Detect and handle outliers using the IQR method.
- Perform descriptive statistical analysis.
- Analyze relationships using Pearson correlation.

## 📂 Dataset Information

- **Dataset:** Sleep Debt & Screen Time: Late Night Phone Habits
- **Source:** Kaggle
- **Original Records:** 8,505
- **Features:** 18
- **Target Variable:** `next_day_fatigue_score`

Dataset: [Kaggle – Sleep Debt & Screen Time](https://www.kaggle.com/datasets/samartalwar/sleep-debt-and-screen-time-late-night-phone-habits)

## 🛠️ Technologies Used

- R Programming
- RStudio
- caret
- corrplot
- Data Visualization
- Statistical Analysis

## ⚙️ Project Workflow

1. Data Import and Understanding
2. Exploratory Data Analysis (EDA)
3. Data Visualization using Histograms and Boxplots
4. Missing Value Handling (Median and Mode Imputation)
5. Incorrect Entry Detection and Correction
6. Duplicate Record Removal
7. Outlier Detection and IQR Capping
8. Categorical Data Transformation
9. Training and Testing Split (80:20)
10. Descriptive Statistics
11. Pearson Correlation Analysis
12. Correlation Heatmap

## 📊 Data Preprocessing Results

| Description | Result |
|---|---:|
| Original Records | 8,505 |
| Original Features | 18 |
| Missing Values Identified | 45 |
| Duplicate Records Removed | 5 |
| Final Records | 8,500 |
| Final Features | 18 |

### Missing Value Treatment
- Median imputation for numerical variables.
- Mode imputation for gender.

### Outlier Treatment
- Boxplot analysis.
- IQR-based outlier detection.
- IQR capping for selected numerical variables.

## 📈 Key Findings

Pearson correlation analysis revealed the following relationships with next-day fatigue:

| Variable | Correlation |
|---|---:|
| Morning Alarm Snoozes | +0.88 |
| Sleep Latency | +0.74 |
| Bedtime Phone Usage | +0.71 |
| Caffeine Intake | +0.17 |
| Total Sleep Hours | -0.88 |

**Key Observations:**
- Morning alarm snoozes showed a strong positive correlation with fatigue.
- Sleep latency and bedtime phone usage also showed positive correlations.
- Total sleep hours showed a strong negative correlation with fatigue.
- Evening caffeine intake showed a weak positive correlation.

These findings represent associations in the dataset, not proof of causation.

## 📂 Repository Structure

```text
Predicting-Next-Day-Fatigue/
│
├── assets/
│   └── project-overview.png
│
├── code.R
├── README.md
└── DATA_SCIENCE_PROJECT_REPORT.pdf
```

## 📌 Project Scope

This project focuses on data exploration, preprocessing, visualization, and statistical analysis.

The cleaned dataset was divided into:
- Training Data: 6,801 records (80%)
- Testing Data: 1,699 records (20%)

**Note:** Predictive machine learning models were not built or evaluated in this project. The prepared dataset can be used for future predictive modeling.

## 🚀 Future Work

- Develop machine learning models for fatigue prediction.
- Compare different prediction algorithms.
- Evaluate model performance.
- Develop a fatigue analysis and recommendation system.

## 👨‍💻 Project Information

**Course:** Introduction to Data Science  
**Course Code:** CSC4180  
**Institution:** American International University-Bangladesh (AIUB)  
**Semester:** Fall 2026-2027  
**Project Type:** Group Academic Project

**Team Members:**
- MD MEHBUB MOSTAQUE
- MD SHAKIB HASAN SHAFIN
- MOHAMMAD SHAFI
- SOYGAT RAHMAN SOYAD

---

*This project was developed as part of an academic Data Science assignment using R programming.*
