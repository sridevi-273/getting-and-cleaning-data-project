# Load required library
library(dplyr)

# Set dataset path
path <- "UCI HAR Dataset"

# Read training data
x_train <- read.table(
  file.path(path, "train", "X_train.txt")
)

# Read testing data
x_test <- read.table(
  file.path(path, "test", "X_test.txt")
)

# Combine training and testing data
x_data <- rbind(x_train, x_test)

# Read activity labels
y_train <- read.table(
  file.path(path, "train", "y_train.txt")
)

y_test <- read.table(
  file.path(path, "test", "y_test.txt")
)

y_data <- rbind(y_train, y_test)

# Read subject data
subject_train <- read.table(
  file.path(path, "train", "subject_train.txt")
)

subject_test <- read.table(
  file.path(path, "test", "subject_test.txt")
)

subject <- rbind(subject_train, subject_test)

# Read feature names
features <- read.table(
  file.path(path, "features.txt"),
  stringsAsFactors = FALSE
)

# Select mean and standard deviation measurements
selected <- grep(
  "mean\\(\\)|std\\(\\)",
  features[, 2]
)

x_data <- x_data[, selected]

# Assign descriptive variable names
names(x_data) <- features[selected, 2]

# Read activity labels
activity_labels <- read.table(
  file.path(path, "activity_labels.txt")
)

activity <- factor(
  y_data[, 1],
  levels = activity_labels[, 1],
  labels = activity_labels[, 2]
)

# Create tidy dataset
data <- cbind(
  subject = subject[, 1],
  activity = activity,
  x_data
)
names(data) <- gsub("^t", "Time", names(data))
names(data) <- gsub("^f", "Frequency", names(data))
names(data) <- gsub("Acc", "Accelerometer", names(data))
names(data) <- gsub("Gyro", "Gyroscope", names(data))
names(data) <- gsub("BodyBody", "Body", names(data))
names(data) <- gsub("Mag", "Magnitude", names(data))
names(data) <- gsub("-mean\\(\\)", "Mean", names(data))
names(data) <- gsub("-std\\(\\)", "StandardDeviation", names(data))
# Calculate averages by subject and activity
tidy_data <- data %>%
  group_by(subject, activity) %>%
  summarise(
    across(everything(), mean),
    .groups = "drop"
  )

# Save tidy dataset
write.table(
  tidy_data,
  "tidydata.txt",
  row.names = FALSE
)