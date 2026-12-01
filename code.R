sleep_data <- read.csv(
  file.choose(),
  stringsAsFactors = FALSE
)

dim(sleep_data)

# Check dataset dimensions
dim(sleep_data)

# Display first 6 rows
head(sleep_data)


# Create a copy of original dataset
set.seed(123)

sleep_data_modified <- sleep_data

n <- nrow(sleep_data_modified)

# --------------------------------
# 1. Introduce Missing Values
# --------------------------------

missing_phone <- sample(1:n, 20)
remaining <- setdiff(1:n, missing_phone)

missing_sleep <- sample(remaining, 15)
remaining <- setdiff(remaining, missing_sleep)

missing_gender <- sample(remaining, 10)
remaining <- setdiff(remaining, missing_gender)

sleep_data_modified$bedtime_phone_minutes[missing_phone] <- NA
sleep_data_modified$total_sleep_hours[missing_sleep] <- NA
sleep_data_modified$gender[missing_gender] <- NA


# --------------------------------
# 2. Introduce Incorrect Entries
# --------------------------------

wrong_rows <- sample(remaining, 9)
remaining <- setdiff(remaining, wrong_rows)

sleep_data_modified$age[wrong_rows[1]] <- -5
sleep_data_modified$bedtime_phone_minutes[wrong_rows[2]] <- -10
sleep_data_modified$screen_brightness_pct[wrong_rows[3]] <- 150
sleep_data_modified$blue_light_filter_active[wrong_rows[4]] <- 2
sleep_data_modified$caffeine_post_5pm_mg[wrong_rows[5]] <- -20
sleep_data_modified$physical_activity_min[wrong_rows[6]] <- -5
sleep_data_modified$total_sleep_hours[wrong_rows[7]] <- 30
sleep_data_modified$next_day_fatigue_score[wrong_rows[8]] <- 15
sleep_data_modified$sleep_latency_min[wrong_rows[9]] <- -3


# --------------------------------
# 3. Introduce Artificial Outliers
# --------------------------------

outlier_rows <- sample(remaining, 5)
remaining <- setdiff(remaining, outlier_rows)

sleep_data_modified$bedtime_phone_minutes[outlier_rows[1]] <- 240
sleep_data_modified$caffeine_post_5pm_mg[outlier_rows[2]] <- 500
sleep_data_modified$physical_activity_min[outlier_rows[3]] <- 300
sleep_data_modified$sleep_latency_min[outlier_rows[4]] <- 180
sleep_data_modified$total_sleep_hours[outlier_rows[5]] <- 2


# --------------------------------
# 4. Introduce Duplicate Rows
# --------------------------------

duplicate_rows <- sample(remaining, 5)

sleep_data_modified <- rbind(
  sleep_data_modified,
  sleep_data_modified[duplicate_rows, ]
)


# --------------------------------
# 5. Check Modified Dataset
# --------------------------------

# Dataset dimensions
dim(sleep_data_modified)

# Total missing values
sum(is.na(sleep_data_modified))

# Duplicate rows
sum(duplicated(sleep_data_modified))

# Duplicate user IDs
sum(duplicated(sleep_data_modified$user_id))

# Save modified dataset
write.csv(
  sleep_data_modified,
  "sleep_data_modified.csv",
  row.names = FALSE
)

# Dataset Overview
dim(sleep_data_modified)

# Total rows
nrow(sleep_data_modified)

# Total columns
ncol(sleep_data_modified)

# Display first 6 rows
head(sleep_data_modified)

# Dataset structure
str(sleep_data_modified)

# Dataset summary
summary(sleep_data_modified)

# Histogram of Next-Day Fatigue Score

hist(
  sleep_data_modified$next_day_fatigue_score,
  main = "Next-Day Fatigue Distribution",
  xlab = "Fatigue Score",
  ylab = "Frequency",
  col = "pink",
  border = "black"
)

hist(
  na.omit(sleep_data_modified$bedtime_phone_minutes),
  main = "Bedtime Phone Usage Distribution",
  xlab = "Phone Usage (Minutes)",
  ylab = "Frequency",
  col = "skyblue",
  border = "black"
)

hist(
  na.omit(sleep_data_modified$total_sleep_hours),
  main = "Sleep Duration Distribution",
  xlab = "Sleep Hours",
  ylab = "Frequency",
  col = "lightgreen",
  border = "black"
)

hist(
  na.omit(sleep_data_modified$caffeine_post_5pm_mg),
  main = "Evening Caffeine Intake Distribution",
  xlab = "Caffeine Intake (mg)",
  ylab = "Frequency",
  col = "orange",
  border = "black"
)

# 1. Fatigue Score Boxplot
boxplot(
  sleep_data_modified$next_day_fatigue_score,
  main = "Fatigue Score - Outlier Detection",
  ylab = "Fatigue Score",
  col = "pink"
)

# 2. Phone Usage Boxplot
boxplot(
  na.omit(sleep_data_modified$bedtime_phone_minutes),
  main = "Phone Usage - Outlier Detection",
  ylab = "Minutes",
  col = "skyblue"
)

# 3. Sleep Duration Boxplot
boxplot(
  na.omit(sleep_data_modified$total_sleep_hours),
  main = "Sleep Duration - Outlier Detection",
  ylab = "Sleep Hours",
  col = "lightgreen"
)

# 4. Caffeine Intake Boxplot
boxplot(
  sleep_data_modified$caffeine_post_5pm_mg,
  main = "Caffeine Intake - Outlier Detection",
  ylab = "Caffeine (mg)",
  col = "orange"
)

# Outlier Detection using IQR Method

variables <- c(
  "next_day_fatigue_score",
  "bedtime_phone_minutes",
  "total_sleep_hours",
  "caffeine_post_5pm_mg"
)

for (v in variables) {
  
  x <- na.omit(sleep_data_modified[[v]])
  
  Q1 <- quantile(x, 0.25)
  Q3 <- quantile(x, 0.75)
  
  IQR_value <- IQR(x)
  
  lower_limit <- Q1 - 1.5 * IQR_value
  upper_limit <- Q3 + 1.5 * IQR_value
  
  outliers <- x[
    x < lower_limit | x > upper_limit
  ]
  
  cat("\nVariable:", v, "\n")
  cat("Lower Limit:", lower_limit, "\n")
  cat("Upper Limit:", upper_limit, "\n")
  cat("Number of Outliers:", length(outliers), "\n")
}

# Check missing values in each column

colSums(is.na(sleep_data_modified))

# Calculate total missing values

sum(is.na(sleep_data_modified))

# Calculate missing value percentage

colMeans(is.na(sleep_data_modified)) * 100

# Create a working copy
sleep_data_clean <- sleep_data_modified

# Calculate median values
phone_median <- median(
  sleep_data_clean$bedtime_phone_minutes,
  na.rm = TRUE
)

sleep_median <- median(
  sleep_data_clean$total_sleep_hours,
  na.rm = TRUE
)

# Calculate mode of gender
gender_mode <- names(
  which.max(table(sleep_data_clean$gender))
)

# Replace missing phone usage values
sleep_data_clean$bedtime_phone_minutes[
  is.na(sleep_data_clean$bedtime_phone_minutes)
] <- phone_median

# Replace missing sleep duration values
sleep_data_clean$total_sleep_hours[
  is.na(sleep_data_clean$total_sleep_hours)
] <- sleep_median

# Replace missing gender values
sleep_data_clean$gender[
  is.na(sleep_data_clean$gender)
] <- gender_mode

# Check missing values after handling
colSums(is.na(sleep_data_clean))

# Check total missing values
sum(is.na(sleep_data_clean))

# Check total rows
nrow(sleep_data_clean)



# Check incorrect entries in the dataset

invalid_counts <- c(
  Age = sum(sleep_data_clean$age < 0 |
              sleep_data_clean$age > 120, na.rm = TRUE),
  
  Phone_Usage = sum(
    sleep_data_clean$bedtime_phone_minutes < 0,
    na.rm = TRUE
  ),
  
  Screen_Brightness = sum(
    sleep_data_clean$screen_brightness_pct < 0 |
      sleep_data_clean$screen_brightness_pct > 100,
    na.rm = TRUE
  ),
  
  Blue_Light_Filter = sum(
    !sleep_data_clean$blue_light_filter_active %in% c(0, 1),
    na.rm = TRUE
  ),
  
  Caffeine = sum(
    sleep_data_clean$caffeine_post_5pm_mg < 0,
    na.rm = TRUE
  ),
  
  Physical_Activity = sum(
    sleep_data_clean$physical_activity_min < 0,
    na.rm = TRUE
  ),
  
  Sleep_Hours = sum(
    sleep_data_clean$total_sleep_hours <= 0 |
      sleep_data_clean$total_sleep_hours > 24,
    na.rm = TRUE
  ),
  
  Sleep_Latency = sum(
    sleep_data_clean$sleep_latency_min < 0,
    na.rm = TRUE
  ),
  
  Fatigue_Score = sum(
    sleep_data_clean$next_day_fatigue_score < 1 |
      sleep_data_clean$next_day_fatigue_score > 10,
    na.rm = TRUE
  )
)

print(invalid_counts)


# Handling Incorrect Entries

# 1. Age
idx <- which(sleep_data_clean$age < 0 |
               sleep_data_clean$age > 120)

sleep_data_clean$age[idx] <- round(
  median(sleep_data_clean$age[
    sleep_data_clean$age >= 0 &
      sleep_data_clean$age <= 120
  ])
)


# 2. Bedtime Phone Usage
idx <- which(sleep_data_clean$bedtime_phone_minutes < 0 |
               sleep_data_clean$bedtime_phone_minutes > 1440)

sleep_data_clean$bedtime_phone_minutes[idx] <- round(
  median(sleep_data_clean$bedtime_phone_minutes[
    sleep_data_clean$bedtime_phone_minutes >= 0 &
      sleep_data_clean$bedtime_phone_minutes <= 1440
  ])
)


# 3. Screen Brightness
idx <- which(sleep_data_clean$screen_brightness_pct < 0 |
               sleep_data_clean$screen_brightness_pct > 100)

sleep_data_clean$screen_brightness_pct[idx] <- round(
  median(sleep_data_clean$screen_brightness_pct[
    sleep_data_clean$screen_brightness_pct >= 0 &
      sleep_data_clean$screen_brightness_pct <= 100
  ])
)


# 4. Blue Light Filter
valid_filter <- sleep_data_clean$blue_light_filter_active[
  sleep_data_clean$blue_light_filter_active %in% c(0, 1)
]

filter_mode <- as.numeric(
  names(which.max(table(valid_filter)))
)

idx <- which(
  !sleep_data_clean$blue_light_filter_active %in% c(0, 1)
)

sleep_data_clean$blue_light_filter_active[idx] <- filter_mode


# 5. Caffeine Intake
idx <- which(sleep_data_clean$caffeine_post_5pm_mg < 0)

sleep_data_clean$caffeine_post_5pm_mg[idx] <- round(
  median(sleep_data_clean$caffeine_post_5pm_mg[
    sleep_data_clean$caffeine_post_5pm_mg >= 0
  ])
)


# 6. Physical Activity
idx <- which(sleep_data_clean$physical_activity_min < 0)

sleep_data_clean$physical_activity_min[idx] <- round(
  median(sleep_data_clean$physical_activity_min[
    sleep_data_clean$physical_activity_min >= 0
  ])
)


# 7. Sleep Duration
idx <- which(sleep_data_clean$total_sleep_hours <= 0 |
               sleep_data_clean$total_sleep_hours > 24)

sleep_data_clean$total_sleep_hours[idx] <- median(
  sleep_data_clean$total_sleep_hours[
    sleep_data_clean$total_sleep_hours > 0 &
      sleep_data_clean$total_sleep_hours <= 24
  ]
)


# 8. Sleep Latency
idx <- which(sleep_data_clean$sleep_latency_min < 0)

sleep_data_clean$sleep_latency_min[idx] <- median(
  sleep_data_clean$sleep_latency_min[
    sleep_data_clean$sleep_latency_min >= 0
  ]
)


# 9. Fatigue Score
idx <- which(sleep_data_clean$next_day_fatigue_score < 1 |
               sleep_data_clean$next_day_fatigue_score > 10)

sleep_data_clean$next_day_fatigue_score[idx] <- median(
  sleep_data_clean$next_day_fatigue_score[
    sleep_data_clean$next_day_fatigue_score >= 1 &
      sleep_data_clean$next_day_fatigue_score <= 10
  ]
)

# Verify corrected entries

invalid_after <- c(
  Age = sum(sleep_data_clean$age < 0 |
              sleep_data_clean$age > 120),
  
  Phone_Usage = sum(
    sleep_data_clean$bedtime_phone_minutes < 0
  ),
  
  Screen_Brightness = sum(
    sleep_data_clean$screen_brightness_pct < 0 |
      sleep_data_clean$screen_brightness_pct > 100
  ),
  
  Blue_Light_Filter = sum(
    !sleep_data_clean$blue_light_filter_active %in% c(0, 1)
  ),
  
  Caffeine = sum(
    sleep_data_clean$caffeine_post_5pm_mg < 0
  ),
  
  Physical_Activity = sum(
    sleep_data_clean$physical_activity_min < 0
  ),
  
  Sleep_Hours = sum(
    sleep_data_clean$total_sleep_hours <= 0 |
      sleep_data_clean$total_sleep_hours > 24
  ),
  
  Sleep_Latency = sum(
    sleep_data_clean$sleep_latency_min < 0
  ),
  
  Fatigue_Score = sum(
    sleep_data_clean$next_day_fatigue_score < 1 |
      sleep_data_clean$next_day_fatigue_score > 10
  )
)

print(invalid_after)

# Check duplicate rows before removal
sum(duplicated(sleep_data_clean))

# Check duplicate user IDs
sum(duplicated(sleep_data_clean$user_id))

# Check total rows
nrow(sleep_data_clean)

# Remove duplicate rows
sleep_data_clean <- sleep_data_clean[
  !duplicated(sleep_data_clean),
]

# Check duplicate rows after removal
sum(duplicated(sleep_data_clean))

# Check duplicate user IDs
sum(duplicated(sleep_data_clean$user_id))

# Check total rows
nrow(sleep_data_clean)

# Select numerical variables for outlier handling

variables <- c(
  "next_day_fatigue_score",
  "bedtime_phone_minutes",
  "total_sleep_hours",
  "caffeine_post_5pm_mg",
  "physical_activity_min",
  "sleep_latency_min"
)

# Calculate IQR limits and outlier counts

for (v in variables) {
  
  x <- na.omit(sleep_data_clean[[v]])
  
  Q1 <- quantile(x, 0.25)
  Q3 <- quantile(x, 0.75)
  
  IQR_value <- IQR(x)
  
  lower_limit <- Q1 - 1.5 * IQR_value
  upper_limit <- Q3 + 1.5 * IQR_value
  
  outliers <- sum(
    x < lower_limit | x > upper_limit
  )
  
  cat("\nVariable:", v, "\n")
  cat("Lower Limit:", lower_limit, "\n")
  cat("Upper Limit:", upper_limit, "\n")
  cat("Outliers:", outliers, "\n")
}


# Variables for outlier handling

variables <- c(
  "bedtime_phone_minutes",
  "total_sleep_hours",
  "caffeine_post_5pm_mg",
  "physical_activity_min",
  "sleep_latency_min"
)

# Store IQR limits
outlier_limits <- list()

# Apply IQR Capping
for (v in variables) {
  
  x <- sleep_data_clean[[v]]
  
  Q1 <- quantile(x, 0.25, na.rm = TRUE)
  Q3 <- quantile(x, 0.75, na.rm = TRUE)
  
  IQR_value <- IQR(x, na.rm = TRUE)
  
  lower_limit <- Q1 - 1.5 * IQR_value
  upper_limit <- Q3 + 1.5 * IQR_value
  
  # Save limits
  outlier_limits[[v]] <- c(
    lower = lower_limit,
    upper = upper_limit
  )
  
  # Apply capping
  sleep_data_clean[[v]] <- pmax(
    lower_limit,
    pmin(sleep_data_clean[[v]], upper_limit)
  )
}

# Verify outliers after capping
for (v in variables) {
  
  limits <- outlier_limits[[v]]
  
  remaining <- sum(
    sleep_data_clean[[v]] < limits["lower"] |
      sleep_data_clean[[v]] > limits["upper"],
    na.rm = TRUE
  )
  
  cat(v, ":", remaining, "remaining outliers\n")
}

# Check total rows
nrow(sleep_data_clean)

# Convert categorical variables into factors

sleep_data_clean$gender <-
  as.factor(sleep_data_clean$gender)

sleep_data_clean$occupation_type <-
  as.factor(sleep_data_clean$occupation_type)

sleep_data_clean$chronotype <-
  as.factor(sleep_data_clean$chronotype)

sleep_data_clean$primary_bedtime_app <-
  as.factor(sleep_data_clean$primary_bedtime_app)

sleep_data_clean$sleep_debt_category <-
  as.factor(sleep_data_clean$sleep_debt_category)

# Convert binary variable into factor

sleep_data_clean$blue_light_filter_active <-
  factor(
    sleep_data_clean$blue_light_filter_active,
    levels = c(0, 1),
    labels = c("No", "Yes")
  )

# Check updated data types

str(sleep_data_clean)

library(caret)
# Set seed
set.seed(123)

# Create training index
trainIndex <- createDataPartition(
  sleep_data_clean$next_day_fatigue_score,
  p = 0.8,
  list = FALSE
)

# Create training dataset
trainData <- sleep_data_clean[trainIndex, ]

# Create testing dataset
testData <- sleep_data_clean[-trainIndex, ]

# Check training rows
nrow(trainData)

# Check testing rows
nrow(testData)

# Check total rows
nrow(trainData) + nrow(testData)

# Summary of cleaned dataset
summary(sleep_data_clean)

# Select numerical variables
numeric_data <- sleep_data_clean[
  sapply(sleep_data_clean, is.numeric)
]

# Calculate Mean
mean_values <- sapply(numeric_data, mean)

# Calculate Variance
variance_values <- sapply(numeric_data, var)

# Calculate Standard Deviation
sd_values <- sapply(numeric_data, sd)

# Combine statistical results
statistical_summary <- data.frame(
  Mean = mean_values,
  Variance = variance_values,
  Standard_Deviation = sd_values
)

# Display results
round(statistical_summary, 2)

# Select numerical variables
numeric_data <- sleep_data_clean[
  sapply(sleep_data_clean, is.numeric)
]

# Calculate Pearson Correlation
cor_matrix <- cor(
  numeric_data,
  method = "pearson"
)

# Display Correlation Matrix
round(cor_matrix, 2)

# Correlation with Fatigue Score

fatigue_cor <- cor_matrix[
  , "next_day_fatigue_score"
]

# Sort correlations
sort(fatigue_cor, decreasing = TRUE)

# Load corrplot package
library(corrplot)

# Create Correlation Heatmap
corrplot(
  cor_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45,
  title = "Correlation Heatmap",
  mar = c(0, 0, 2, 0)
)