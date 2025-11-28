# Load and inspect the iris dataset
head(iris)
str(iris)
# Get a comprehensive summary
summary(iris)
# Calculate mean
mean(iris$Sepal.Length)
# Calculate median
median(iris$Sepal.Length)
# To find the mode, create a table of frequencies
freq_table <- table(iris$Sepal.Length)
# Find the name of the most frequent value
names(freq_table)[which.max(freq_table)]
# Calculate the range
range_val <- range(iris$Sepal.Length)
max(range_val) - min(range_val)
# Calculate variance
var(iris$Sepal.Length)
# Calculate standard deviation
sd(iris$Sepal.Length)
# Calculate the Interquartile Range
IQR(iris$Sepal.Length)
# Get specific quantiles (e.g., 25th and 75th percentiles)
quantile(iris$Sepal.Length, probs = c(0.25, 0.75))
library(dplyr)
# Calculate mean, sd, and count for each species
iris %>%
  group_by(Species) %>%
  summarise(
    count = n(),
    mean_sepal_length = mean(Sepal.Length),
    sd_sepal_length = sd(Sepal.Length),
    mean_petal_length = mean(Petal.Length),
    sd_petal_length = sd(Petal.Length)
  )
pairs(iris[, 1:4], main = "Scatterplot Matrix of Iris Data", col = iris$Species)
#Reading Data from a URL
#https://drive.google.com/file/d/1A3HpuiX9ojfndnHNWStaGEHKg4_29KR2/view?usp=drive_link"
url <- "https://drive.google.com/uc?export=download&id=1A3HpuiX9ojfndnHNWStaGEHKg4_29KR2"
data <- read.csv(url)
# Load and inspect the iris dataset
head(data)
str(data)
# Get a comprehensive summary
summary(data)
# Calculate mean of age
mean(data$age)
# Calculate median of age
median(data$age)
# To find the mode of age, create a frequency table
freq_table_age <- table(data$age)
# Find the most frequent value (mode)
names(freq_table_age)[which.max(freq_table_age)]

# Calculate the range of age
range_val <- range(data$age)
max(range_val) - min(range_val)

# Calculate variance of age
var(data$age)

# Calculate standard deviation of age
sd(data$age)

# Calculate Interquartile Range (IQR) of age
IQR(data$age)

# Get specific quantiles (25th and 75th percentiles) of age
quantile(data$age, probs = c(0.25, 0.75))
library(dplyr)

# Calculate mean, sd, and count for each location
data %>%
  group_by(location) %>%
  summarise(
    count = n(),
    mean_age = mean(age),
    sd_age = sd(age),
    mean_sql = mean(sql_marks),
    sd_sql = sd(sql_marks),
    mean_excel = mean(excel_marks),
    sd_excel = sd(excel_marks),
    mean_python = mean(python_marks),
    sd_python = sd(python_marks),
    mean_power_bi = mean(power_bi_marks),
    sd_power_bi = sd(power_bi_marks),
    mean_english = mean(english_marks),
    sd_english = sd(english_marks)
  )

# Convert location to a factor for coloring
data$location <- as.factor(data$location)

# Scatterplot matrix for marks, colored by location factor
pairs(data[, c("sql_marks", "excel_marks", "python_marks", "power_bi_marks", "english_marks")],
      main = "Scatterplot Matrix of Student Marks",
      col = data$location)