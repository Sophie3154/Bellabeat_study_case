-- ========================================================
-- minuteMETsNarrow
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	ActivityMinute,
	COUNT(*) AS duplicated
FROM bronze.minuteMETsNarrow
GROUP BY Id, ActivityMinute
HAVING COUNT(*) > 1;

-- Check for id count and METs min and max values
SELECT
	COUNT(DISTINCT Id) AS id_nb,
	MIN(METs) AS min_mets,
	MAX(METs) AS max_mets
FROM bronze.minuteMETsNarrow;

-- Check if there are METs <= 0
SELECT
	Id,
	ActivityMinute,
	METs
FROM bronze.minuteMETsNarrow
WHERE METs <= 0;

-- Convert METs values to Float
SELECT 
	Id,
	ActivityMinute,
	CAST(METs AS FLOAT) /10 AS METs
FROM bronze.minuteMETsNarrow;

-- Create a Activity_Level column to categorize METs values
SELECT *,
	CASE WHEN METs <= 1.0 THEN 'Rest'
    	 WHEN METs < 3 THEN 'Light Activity'
    	 WHEN METs < 6 THEN 'Moderate Activity'
    	 ELSE 'High-Intensity Activity'
	END AS Activity_Level
FROM bronze.minuteMETsNarrow;

-- ========================================================
-- dailyActivity_merged
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	ActivityDate,
	COUNT(*) AS duplicated
FROM bronze.dailyActivity_merged
GROUP BY Id, ActivityDate
HAVING COUNT(*) > 1;

-- Check for id count and mix/max values
SELECT
	COUNT(DISTINCT Id) as id_nb,
	MIN(TotalSteps) AS min_steps,
	MAX(TotalSteps) AS max_steps
FROM bronze.dailyActivity_merged;

-- Check for total steps and calories less or equal to 0
SELECT
	*
FROM bronze.dailyActivity_merged
WHERE TotalSteps <= 0 AND Calories <= 0;

-- Check when TotalDistance and TrackerDistance are different
SELECT
	*
FROM (
	SELECT
		*
	FROM bronze.dailyActivity_merged
	WHERE TotalSteps != 0 AND Calories != 0
)t
WHERE TotalDistance != TrackerDistance;

-- Check if, in some rows, TrackerDistance is higher than TotalDistance
SELECT
	*
FROM bronze.dailyActivity_merged
WHERE TrackerDistance > TotalDistance;

-- Check the rows with LoggedActivitiesDistance different to 0
SELECT
	*
FROM bronze.dailyActivity_merged
WHERE LoggedActivitiesDistance != 0;

-- Check for duplicates
SELECT
	Id,
	ActivityDate,
	COUNT(*) AS nb_duplicates
FROM bronze.dailyActivity_merged
GROUP BY Id, ActivityDate
HAVING COUNT(*) > 1;

-- Check for inconsistent minute values
SELECT *
FROM bronze.dailyActivity_merged
WHERE (VeryActiveMinutes + FairlyActiveMinutes + LightlyActiveMinutes + SedentaryMinutes) > 1440;

-- ========================================================
-- heartrate_seconds
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	Time_sec,
	COUNT(*) AS duplicated
FROM bronze.heartrate_seconds
GROUP BY Id, Time_sec
HAVING COUNT(*) > 1;

-- Check for users count
SELECT
	COUNT(DISTINCT Id) AS id_nb
FROM bronze.heartrate_seconds;

-- Check for inconsistent heartrate values
SELECT 
	Id,
	Time_sec,
	Heartrate
FROM bronze.heartrate_seconds
WHERE Heartrate <= 0 OR Heartrate > 220;

-- Data aggregation and convertion of seconds to days
SELECT
	MIN(min_heartrate) AS min_min_heart,
	MAX(min_heartrate) AS max_min_heart,
	MIN(max_heartrate) AS min_max_heart,
	MAX(max_heartrate) AS max_max_heart
FROM (
SELECT 
	Id,
	CAST(Time_sec AS DATE) AS ActivityDate,
	ROUND(AVG(CAST(Heartrate AS FLOAT)),2) AS avg_heartrate,
	MIN(Heartrate) AS min_heartrate,
	MAX(Heartrate) AS max_heartrate
FROM bronze.heartrate_seconds
GROUP BY Id, CAST(Time_sec AS DATE))t;

-- Convert seconds to hours
SELECT 
	Id,
	DATETRUNC(hour, Time_sec) AS ActivityHour,
	Heartrate
FROM bronze.heartrate_seconds
GROUP BY Id, DATETRUNC(hour, Time_sec), Heartrate;

-- -- Check for id count and min/max heartrate values
SELECT
	MIN(min_heartrate_hour) AS min_min_heart_h,
	MAX(min_heartrate_hour) AS max_min_heart_h,
	MIN(max_heartrate_hour) AS min_max_heart_h,
	MAX(max_heartrate_hour) AS max_max_heart_h
FROM (
SELECT 
	Id,
	DATETRUNC(hour, Time_sec) AS ActivityHour,
	ROUND(AVG(CAST(Heartrate AS FLOAT)),2) AS avg_heartrate_hour,
	MIN(Heartrate) AS min_heartrate_hour,
	MAX(Heartrate) AS max_heartrate_hour
FROM bronze.heartrate_seconds
GROUP BY Id, DATETRUNC(hour, Time_sec))t;

-- ========================================================
-- hourlyCalories
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	ActivityHour,
	COUNT(*) AS duplicated
FROM bronze.hourlyCalories
GROUP BY Id, ActivityHour
HAVING COUNT(*) > 1;

-- Check for id count and min/max calories values
SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	MIN(Calories) AS min_cal,
	MAX(Calories) AS max_cal
FROM bronze.hourlyCalories;

-- ========================================================
-- hourlyIntensities
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	ActivityHour,
	COUNT(*) AS duplicated
FROM bronze.hourlyIntensities
GROUP BY Id, ActivityHour
HAVING COUNT(*) > 1;

-- Check if TotalIntensity/60 is equal to AverageIntensity
SELECT *
FROM(
SELECT 
	Id,
	ActivityHour,
	ROUND(AverageIntensity,2) AS AverageIntensity,
	ROUND(CAST(TotalIntensity AS FLOAT) / 60, 2) AS avg_int
 FROM bronze.hourlyIntensities)t
 WHERE AverageIntensity != avg_int;

-- Check for id count and min/max values
 SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	MIN(TotalIntensity) AS min_int,
	MIN(AverageIntensity) AS min_avg_int,
	MAX(TotalIntensity) AS max_int,
	MAX(AverageIntensity) AS max_avg_int
 FROM bronze.hourlyIntensities;

 -- ========================================================
-- hourlySteps
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	ActivityHour,
	COUNT(*) AS duplicated
FROM bronze.hourlySteps
GROUP BY Id, ActivityHour
HAVING COUNT(*) > 1;

-- Check for id count
SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	MIN(StepTotal) AS min_step,
	MAX(StepTotal) AS max_step
FROM bronze.hourlySteps;

-- ========================================================
-- minuteCaloriesNarrow
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	ActivityMinute,
	COUNT(*) AS duplicated
FROM bronze.minuteCaloriesNarrow
GROUP BY Id, ActivityMinute
HAVING COUNT(*) > 1;

-- Check for id count and min/max values
SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	MIN(Calories) AS min_calories,
	MAX(Calories) AS max_calories
FROM bronze.minuteCaloriesNarrow;

-- Check data with 0 calorie
SELECT *
FROM bronze.minuteCaloriesNarrow
WHERE Calories = 0;

-- ========================================================
-- minuteIntensitiesNarrow
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	ActivityMinute,
	COUNT(*) AS duplicated
FROM bronze.minuteIntensitiesNarrow
GROUP BY Id, ActivityMinute
HAVING COUNT(*) > 1;

-- Check for id count and min/max values
SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	MIN(Intensity) AS min_intensity,
	MAX(Intensity) AS max_intensity
FROM bronze.minuteIntensitiesNarrow;

SELECT 
	Id,
	ActivityMinute,
	Intensity,
	CASE WHEN Intensity = 0 THEN 'Rest'
  		 WHEN Intensity = 1 THEN 'Light Activity'
  		 WHEN Intensity = 2 THEN 'Moderate Activity'
  		 WHEN Intensity = 3 THEN 'High-Intensity Activity'
  		 ELSE 'N/A'
	END AS Activity_Level
FROM bronze.minuteIntensitiesNarrow;

-- ========================================================
-- minuteSleep
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	date_min,
	COUNT(*) AS duplicated
FROM bronze.minuteSleep
GROUP BY Id, date_min
HAVING COUNT(*) > 1;

-- Check for id count and min/max values
SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	MIN(sleep_state) AS min_sleep,
	MAX(sleep_state) AS max_sleep
FROM bronze.minuteSleep;

-- Create a sleep category
SELECT 
	Id,
	date_min,
	sleep_state,
	CASE WHEN sleep_state = 1 THEN 'Asleep'
  		 WHEN sleep_state = 2 THEN 'Restless'
  		 WHEN sleep_state = 3 THEN 'Awake'
  		 ELSE 'N/A'
	END AS sleep_category,
	logId
FROM bronze.minuteSleep;

-- ========================================================
-- minuteStepsNarrow
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	ActivityMinute,
	COUNT(*) AS duplicates
FROM bronze.minuteStepsNarrow
GROUP BY Id, ActivityMinute
HAVING COUNT(*) > 1;

-- Check for id count and min/max values
SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	MIN(Steps) AS min_steps,
	MAX(Steps) AS max_steps
FROM bronze.minuteStepsNarrow;

-- ========================================================
-- sleepDay
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	SleepDay,
	COUNT(*) AS duplicates
FROM bronze.sleepDay
GROUP BY Id, SleepDay
HAVING COUNT(*) > 1;

-- Check for id count and min/max values
SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	MIN(TotalSleepRecords) AS min_sleep_rec,
	MAX(TotalSleepRecords) AS max_sleep_rec,
	MIN(TotalMinutesAsleep) AS min_asleep,
	MAX(TotalMinutesAsleep) AS max_asleep,
	MIN(TotalTimeInBed) AS min_bed,
	MAX(TotalTimeInBed) AS max_bed
FROM bronze.sleepDay;

-- Check for high value in TotalTimeInBed
SELECT *
FROM bronze.sleepDay
WHERE TotalTimeInBed = 961;

-- ========================================================
-- weightLogInfo
-- ========================================================

-- Check for duplicates
SELECT 
	Id,
	Log_Date,
	COUNT(*) AS duplicates
FROM bronze.weightLogInfo
GROUP BY Id, Log_Date
HAVING COUNT(*) > 1;

-- Check for IsManualReport values
SELECT DISTINCT
	IsManualReport,
	COUNT(*) OVER(ORDER BY IsManualReport) AS number
FROM bronze.weightLogInfo;

-- Check for id count and min/max values
SELECT 
	COUNT(DISTINCT Id) AS id_nb,
	ROUND(MIN(WeightKg),2) AS min_kg,
	ROUND(MAX(WeightKg),2) AS max_kg,
	ROUND(MIN(WeightPounds),2) AS min_pounds,
	ROUND(MAX(WeightPounds),2) AS max_pounds,
	ROUND(MIN(BMI),2) AS min_bmi,
	ROUND(MAX(BMI),2) AS max_bmi
FROM bronze.weightLogInfo;

-- Create a bmi category column
SELECT 
	Id,
	Log_Date,
	WeightKg,
	WeightPounds,
	BMI,
	CASE WHEN BMI < 18.5 THEN 'Underweight'
  		 WHEN BMI < 25 THEN 'Healthy weight'
  		 WHEN BMI < 30 THEN 'Overweight'
  		 ELSE 'Obesity'
	END AS BMI_category,
	IsManualReport,
	LogId
FROM bronze.weightLogInfo;
