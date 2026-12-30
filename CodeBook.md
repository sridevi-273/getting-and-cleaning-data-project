# Code Book

## Overview
This code book describes the source data, variables, summaries, and transformations performed by `run_analysis.R` to produce the tidy dataset `tidydata.txt` for the Getting and Cleaning Data Course Project.

## Source Data
* **Dataset**: Human Activity Recognition Using Smartphones Dataset (UCI Machine Learning Repository).
* **Collection**: Recordings of 30 volunteers performing six activities (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`) while wearing a Samsung Galaxy S smartphone on the waist with embedded accelerometer and gyroscope sensors.
* **Raw Input Files Used**:
  * `features.txt` — List of all 561 feature names.
  * `activity_labels.txt` — Links numeric activity IDs (1–6) with descriptive activity names.
  * `train/X_train.txt`, `train/y_train.txt`, `train/subject_train.txt` — Training set measurements, activity IDs, and subject IDs.
  * `test/X_test.txt`, `test/y_test.txt`, `test/subject_test.txt` — Test set measurements, activity IDs, and subject IDs.

## Transformations Performed (`run_analysis.R`)
1. **Merged training and test sets** (`X`, `y`, and `subject` files) using row binding (`rbind`) and column binding (`cbind`) into one combined dataset.
2. **Extracted mean and standard deviation measurements** by selecting only variables matching `mean()` and `std()` from `features.txt` (excluding `meanFreq()` and `angle()` features).
3. **Applied descriptive activity names** by replacing numeric activity codes (1–6) with the corresponding labels from `activity_labels.txt`.
4. **Labeled variables descriptively** by expanding abbreviations and removing special characters:
   * Leading `t` → `time`
   * Leading `f` → `frequency`
   * `Acc` → `Accelerometer`
   * `Gyro` → `Gyroscope`
   * `Mag` → `Magnitude`
   * `BodyBody` → `Body`
   * `-mean()` → `Mean`
   * `-std()` → `StandardDeviation`
5. **Created the independent tidy dataset (`tidydata.txt`)** by grouping the dataset by `subjectId` and `activity`, calculating the average (`mean`) of each measurement variable for each subject–activity pair, and saving the result with `write.table(..., row.names = FALSE)`.

## Identifiers
* `subjectId` (integer, 1–30): Unique identifier for each volunteer who performed the activities.
* `activity` (factor, 6 levels): Activity performed by the subject:
  * `WALKING`
  * `WALKING_UPSTAIRS`
  * `WALKING_DOWNSTAIRS`
  * `SITTING`
  * `STANDING`
  * `LAYING`

## Measurement Variables & Units
* **Units**: All sensor measurements in the original dataset were normalized and bounded within `[-1, 1]`, so the values in `tidydata.txt` are **unitless** averages for each `(subjectId, activity)` pair.
* **Naming Pattern**:
  * Domain prefix: `time` (time-domain signals) or `frequency` (frequency-domain signals via FFT)
  * Signal source: `BodyAccelerometer`, `GravityAccelerometer`, `BodyGyroscope`
  * Derived metrics: `Jerk`, `Magnitude`
  * Summary statistic: `Mean` or `StandardDeviation`
  * Axis suffix (when applicable): `X`, `Y`, or `Z`
