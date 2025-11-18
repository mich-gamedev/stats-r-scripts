# Enter next lines in R terminal / radian if not viewing in R studio.
# > install.packages("remotes")
# > remotes::install_github("httpgd")
# > install.packages("gt")
# > install.packages("dplyr")

# For running code:
# > radian
# <Ctrl+A> then drag code to terminal

path <- "/home/mich/Documents/school_work/notes/stats/r_scripts/obesity_data/obesity.csv"
csv <- read.csv(path)

# comment out in Rstudio
library(httpgd)
library(unigd)
library(gt)
library(plyr)
library(dplyr)
print("Open link below in browser to view data visualizations")
httpgd::hgd()
# # # # # # # # # # # #

# 3. Column shorthands
age       <- csv$Age
gender    <- csv$Gender
height    <- csv$Height
weight    <- csv$Weight
bmi       <- csv$BMI
act_level <- csv$PhysicalActivityLevel
obesity   <- csv$ObesityCategory
# 6.
barplot(table(obesity), main = "Problem 6: Bar graph of obesity categories")
# 7.
pie(table(gender),  main = "Problem 7: Pie chart of gender categories")
# 8.
print("----- 8. BMI Summary -----")
print(paste("mean =", mean(bmi), "±", sd(bmi)))
print(summary(bmi))
# 9.
bmi_quartile <- quantile(bmi)
bmi_iqr <- bmi_quartile[3] - bmi_quartile[1]

bmi_lo <- bmi_quartile[2] - (bmi_iqr * 1.5)
bmi_hi <- bmi_quartile[2] + (bmi_iqr * 1.5)

bmi_outlier_result <- sapply(bmi, function(x) x < bmi_lo | x > bmi_hi)
print("-- 9. BMI Outlier Test ---")
print(bmi[bmi_outlier_result])
# 10.
hist(bmi, main = "Problem 10: Histogram of BMIs")
# 11.
boxplot(bmi, main = "Problem 11: Box plot of BMIs")
# 12.
print("------ 12. Two-way -------")
gender_obesity_frame <- data.frame(
  col1 = gender,
  col2 = obesity
)
table(gender_obesity_frame$col1, gender_obesity_frame$col2)
# 13.
