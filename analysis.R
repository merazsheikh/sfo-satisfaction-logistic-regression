install.packages("ggplot2")
library(ggplot2)


df <- read.csv('O:/Data Analytics & Visualisation/Assignment 1/assessment-1-k2453542.csv')

# Bar plot for Department
ggplot(df, aes(x = department)) +
  geom_bar(fill = "steelblue") +
  theme_minimal() +
  ylim(0,150) +
  labs(title = "Distribution of Department", 
       x = "Department", 
       y = "Count") +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure 1: Count of records for each department.")

range(df$sick_days)

ggplot(df, aes(x = sick_days)) +
  geom_histogram(binwidth = 12, fill = "skyblue", color = "black") +
  theme_minimal() +
  ylim(0,100) +
  xlim(0,150) +
  labs(title = "Distribution of Sick Days", 
       x = "Sick Days", 
       y = "Frequency") +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure 2: Distribution of sick days.")

ggplot(data, aes(x = response_target)) +
  geom_histogram(binwidth = 5, fill = "lightgreen", color = "black") +
  theme_minimal() +
  labs(title = "Distribution of Response Target (%)", 
       x = "Response Target (%)", 
       y = "Frequency") +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure 3: Distribution of response targets.")

# Boxplot for Response Target Distribution by Department
ggplot(df, aes(x = department, y = response_target, fill = department)) +
  geom_boxplot() +
  labs(title = "Response Target Distribution by Department",
       x = "Department", y = "Response Target (%)") +
  theme_minimal() +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure 3: Response Target Distribution by Department.") +
  scale_fill_brewer(palette = "Set3") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
  
unique(df$department)

ggplot(df, aes(x = response_target)) +
  geom_density(fill = "lightblue", alpha = 0.6) +
  labs(title = "Density Plot of Response Target",
       x = "Response Target (%)", y = "Density") +
  theme_minimal()

ggplot(df, aes(x = sick_days, y = response_target)) +
  geom_point(alpha = 0.6) +
  labs(title = "Response Target vs Sick Days",
       x = "Sick Days", y = "Response Target (%)") +
  theme_minimal()


###########
ggplot(df, aes(x = ftime)) +
  geom_bar(fill = "salmon") +
  theme_minimal() +
  labs(title = "Distribution of Employment Duration", 
       x = "Employment Duration (Full-Time)", 
       y = "Count") +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure 4: Count of employees by duration of full-time employment.")

# Define the order of the categories in 'ftime'
unique(df$ftime)

# Remove any unexpected values or NAs (if necessary)
df$ftime <- as.character(df$ftime) # Convert to character if it's not
df$ftime[is.na(df$ftime)] <- "Unknown"  # Handle NAs if needed

# Convert to factor with predefined levels
df$ftime <- factor(df$ftime, levels = c("Less than 1 year", "1 year", "2 years", "3-5 years", "6-10 years", "5 years", "More than 10 years"))

# Plot the bar chart again
ggplot(df, aes(x = ftime)) +
  geom_bar(fill = "salmon") +
  theme_minimal() +
  ylim(0,100) +
  labs(title = "Distribution of Employment Duration", 
       x = "Employment Duration (Full-Time)", 
       y = "Count") +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure 4: Count of employees by duration of full-time employment.")



#Insight: A majority of employees in the dataset have been employed in a full-time role for less than 1 year, indicating a relatively new workforce in terms of tenure.

ggplot(df, aes(x = ftime)) +
  geom_density(fill = "lightblue", alpha = 0.5) +
  labs(title = "Density of Full-time Employment Duration",
       x = "Full-time Employment Duration (Years)", y = "Density") +
  theme_minimal()


ggplot(df, aes(x = ftime, fill = department)) + 
  geom_bar(position = "dodge") + 
  labs(title = "Full-Time Employment Duration by Department",
       x = "Employment Duration (Full-Time)", 
       y = "Count") +
  scale_fill_brewer(palette = "Set3") +
  theme_minimal() + 
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure: Comparison of employment duration across departments.")



ggplot(df, aes(x = "", fill = ftime)) + 
  geom_bar(width = 1) + 
  coord_polar(theta = "y") + 
  labs(title = "Proportion of Employees by Full-Time Employment Duration") +
  theme_void() + 
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure: Percentage of employees by full-time employment duration.")


ggplot(df, aes(x = ftime)) + 
  geom_bar(fill = "salmon") + 
  facet_wrap(~ department) +
  labs(title = "Full-Time Employment Duration by Department",
       x = "Employment Duration (Full-Time)", 
       y = "Count") +
  theme_minimal() +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure: Employment duration distribution across departments.")

ggplot(df, aes(x = ftime, fill = department)) +
  geom_density(alpha = 0.5) +
  labs(title = "Density Plot of Full-Time Employment Duration by Department",
       x = "Employment Duration (Full-Time)", 
       y = "Density") +
  scale_fill_brewer(palette = "Set3") +
  theme_minimal() +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure: Density plot of full-time employment duration by department.")



##########################################
#q2

install.packages("dplyr")
library(dplyr)


# Remove NA values for response_target before calculating statistics
df_cleaned_response_target <- na.omit(df$response_target)

# Calculate Descriptive Statistics for Sick Days and Response Target (with NA handling)
sick_days_stats <- summary(df$sick_days)
response_target_stats <- summary(df_cleaned_response_target)

# Calculate standard deviation and IQR for Sick Days and Response Target
sick_days_sd <- round(sd(df$sick_days, na.rm = TRUE), 2)
response_target_sd <- round(sd(df_cleaned_response_target), 2)
sick_days_iqr <- round(IQR(df$sick_days, na.rm = TRUE), 2)
response_target_iqr <- round(IQR(df_cleaned_response_target), 2)

# Create tables with added IQR and rounded to two decimals
sick_days_table <- data.frame(
  Statistic = c("Mean", "Median", "Standard Deviation", "IQR", "Minimum", "Maximum"),
  Sick_Days = c(round(mean(df$sick_days, na.rm = TRUE), 2), 
                round(median(df$sick_days, na.rm = TRUE), 2), 
                sick_days_sd, 
                sick_days_iqr, 
                round(min(df$sick_days, na.rm = TRUE), 2), 
                round(max(df$sick_days, na.rm = TRUE), 2))
)

response_target_table <- data.frame(
  Statistic = c("Mean", "Median", "Standard Deviation", "IQR", "Minimum", "Maximum"),
  Response_Target = c(round(mean(df_cleaned_response_target), 2), 
                      round(median(df_cleaned_response_target), 2), 
                      response_target_sd, 
                      response_target_iqr, 
                      round(min(df_cleaned_response_target), 2), 
                      round(max(df_cleaned_response_target), 2))
)

# Frequency tables for Employment Duration (Ftime) and Department
ftime_table <- table(df$ftime)
department_table <- table(df$department)

# Print the tables
print(sick_days_table)
print(response_target_table)
print(ftime_table)
print(department_table)

##################################################

# Frequency table for categorical time variable
time_table <- table(df$time)

# Descriptive Statistics for Sick Days and Response Target (with NA handling)
df_cleaned_response_target <- na.omit(df$response_target)
sick_days_stats <- summary(df$sick_days)
response_target_stats <- summary(df_cleaned_response_target)

# Calculate standard deviation and IQR for Sick Days and Response Target
sick_days_sd <- round(sd(df$sick_days, na.rm = TRUE), 2)
response_target_sd <- round(sd(df_cleaned_response_target), 2)
sick_days_iqr <- round(IQR(df$sick_days, na.rm = TRUE), 2)
response_target_iqr <- round(IQR(df_cleaned_response_target), 2)

# Create tables with added IQR and rounded to two decimals
sick_days_table <- data.frame(
  Statistic = c("Mean", "Median", "Standard Deviation", "IQR", "Minimum", "Maximum"),
  Sick_Days = c(round(mean(df$sick_days, na.rm = TRUE), 2), 
                round(median(df$sick_days, na.rm = TRUE), 2), 
                sick_days_sd, 
                sick_days_iqr, 
                round(min(df$sick_days, na.rm = TRUE), 2), 
                round(max(df$sick_days, na.rm = TRUE), 2))
)

response_target_table <- data.frame(
  Statistic = c("Mean", "Median", "Standard Deviation", "IQR", "Minimum", "Maximum"),
  Response_Target = c(round(mean(df_cleaned_response_target), 2), 
                      round(median(df_cleaned_response_target), 2), 
                      response_target_sd, 
                      response_target_iqr, 
                      round(min(df_cleaned_response_target), 2), 
                      round(max(df_cleaned_response_target), 2))
)

# Frequency table for Employment Duration (Ftime) and Department
ftime_table <- table(df$ftime)
department_table <- table(df$department)

# Print the tables
print(sick_days_table)
print(response_target_table)
print(time_table)
print(ftime_table)
print(department_table)

######################################################
#Q3


# Descriptive statistics for Response Target by Department
response_target_by_department <- aggregate(response_target ~ department, 
                                           data = df, 
                                           FUN = function(x) c(Mean = mean(x), 
                                                               Median = median(x), 
                                                               Std_Dev = sd(x), 
                                                               IQR = IQR(x), 
                                                               Min = min(x), 
                                                               Max = max(x)))

# Format the output for response_target_by_department
response_target_by_department <- data.frame(response_target_by_department)
response_target_by_department$Mean <- round(response_target_by_department$response_target[, "Mean"], 2)
response_target_by_department$Median <- round(response_target_by_department$response_target[, "Median"], 2)
response_target_by_department$Std_Dev <- round(response_target_by_department$response_target[, "Std_Dev"], 2)
response_target_by_department$IQR <- round(response_target_by_department$response_target[, "IQR"], 2)
response_target_by_department$Min <- round(response_target_by_department$response_target[, "Min"], 2)
response_target_by_department$Max <- round(response_target_by_department$response_target[, "Max"], 2)

response_target_by_department <- response_target_by_department[, c("department", "Mean", "Median", "Std_Dev", "IQR", "Min", "Max")]

# Descriptive statistics for Sick Days by Department
sick_days_by_department <- aggregate(sick_days ~ department, 
                                     data = df, 
                                     FUN = function(x) c(Mean = mean(x), 
                                                         Median = median(x), 
                                                         Std_Dev = sd(x), 
                                                         IQR = IQR(x), 
                                                         Min = min(x), 
                                                         Max = max(x)))

# Format the output for sick_days_by_department
sick_days_by_department <- data.frame(sick_days_by_department)
sick_days_by_department$Mean <- round(sick_days_by_department$sick_days[, "Mean"], 2)
sick_days_by_department$Median <- round(sick_days_by_department$sick_days[, "Median"], 2)
sick_days_by_department$Std_Dev <- round(sick_days_by_department$sick_days[, "Std_Dev"], 2)
sick_days_by_department$IQR <- round(sick_days_by_department$sick_days[, "IQR"], 2)
sick_days_by_department$Min <- round(sick_days_by_department$sick_days[, "Min"], 2)
sick_days_by_department$Max <- round(sick_days_by_department$sick_days[, "Max"], 2)

sick_days_by_department <- sick_days_by_department[, c("department", "Mean", "Median", "Std_Dev", "IQR", "Min", "Max")]

# Descriptive statistics for Response Target by Time
response_target_by_time <- aggregate(response_target ~ time, 
                                     data = df, 
                                     FUN = function(x) c(Mean = mean(x), 
                                                         Median = median(x), 
                                                         Std_Dev = sd(x), 
                                                         IQR = IQR(x), 
                                                         Min = min(x), 
                                                         Max = max(x)))

# Format the output for response_target_by_time
response_target_by_time <- data.frame(response_target_by_time)
response_target_by_time$Mean <- round(response_target_by_time$response_target[, "Mean"], 2)
response_target_by_time$Median <- round(response_target_by_time$response_target[, "Median"], 2)
response_target_by_time$Std_Dev <- round(response_target_by_time$response_target[, "Std_Dev"], 2)
response_target_by_time$IQR <- round(response_target_by_time$response_target[, "IQR"], 2)
response_target_by_time$Min <- round(response_target_by_time$response_target[, "Min"], 2)
response_target_by_time$Max <- round(response_target_by_time$response_target[, "Max"], 2)

response_target_by_time <- response_target_by_time[, c("time", "Mean", "Median", "Std_Dev", "IQR", "Min", "Max")]

# Descriptive statistics for Sick Days by Time
sick_days_by_time <- aggregate(sick_days ~ time, 
                               data = df, 
                               FUN = function(x) c(Mean = mean(x), 
                                                   Median = median(x), 
                                                   Std_Dev = sd(x), 
                                                   IQR = IQR(x), 
                                                   Min = min(x), 
                                                   Max = max(x)))

# Format the output for sick_days_by_time
sick_days_by_time <- data.frame(sick_days_by_time)
sick_days_by_time$Mean <- round(sick_days_by_time$sick_days[, "Mean"], 2)
sick_days_by_time$Median <- round(sick_days_by_time$sick_days[, "Median"], 2)
sick_days_by_time$Std_Dev <- round(sick_days_by_time$sick_days[, "Std_Dev"], 2)
sick_days_by_time$IQR <- round(sick_days_by_time$sick_days[, "IQR"], 2)
sick_days_by_time$Min <- round(sick_days_by_time$sick_days[, "Min"], 2)
sick_days_by_time$Max <- round(sick_days_by_time$sick_days[, "Max"], 2)

sick_days_by_time <- sick_days_by_time[, c("time", "Mean", "Median", "Std_Dev", "IQR", "Min", "Max")]

# Print the tables
print("Response Target Statistics by Department:")
print(response_target_by_department)

print("Sick Days Statistics by Department:")
print(sick_days_by_department)

print("Response Target Statistics by Time:")
print(response_target_by_time)

print("Sick Days Statistics by Time:")
print(sick_days_by_time)
####################################

#Q4#

# Define the custom order of the 'time' groups
time_order <- c("Less than 1 year", "1 year", "2 years", "3-5 years", "6-10 years", "More than 10 years")

# Reorder 'time' based on the custom order
df$time <- factor(df$time, levels = time_order)

# Create the boxplot with custom colors
ggplot(df, aes(x = time, y = response_target, fill = time)) +
  geom_boxplot() +
  labs(title = "Response Target by Time Group",
       x = "Time Group", y = "Response Target (%)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure 5: Distribution of Response Target across Time Groups") +
  scale_fill_manual(values = c("skyblue", "lightgreen", "lightpink", "lightyellow", "lightcoral", "lightsalmon"))

###########################################################
#Q5

ggplot(df, aes(x = sick_days, y = response_target)) +
  geom_point(color = "blue") +
  labs(title = "Relationship Between Sick Days and Response Target",
       x = "Sick Days",
       y = "Response Target (%)") +
  theme_minimal() +
  theme(plot.caption = element_text(hjust = 0.5)) +
  labs(caption = "Figure 5: Relationship Between Sick Days and Response Target.")








