--============================================================
-- Overall activity profile
--============================================================

-- Daily average steps, calories, and active/sedentary minutes per user
WITH user_summary AS (
SELECT 
	Id,
	ROUND(AVG(CAST(TotalSteps AS FLOAT)),2) AS avg_steps,
	ROUND(AVG(CAST(VeryActiveMinutes AS FLOAT)),2) AS avg_active_min,
	ROUND(AVG(CAST(SedentaryMinutes AS FLOAT)),2) AS avg_sedentary_min,
	ROUND(AVG(CAST(Calories AS FLOAT)),2) AS avg_calories
FROM silver.dailyActivity_merged
GROUP BY Id
)

SELECT 
	Id,
	avg_steps,
	avg_active_min,
	ROUND(avg_active_min / 60, 2) AS avg_active_hour,
	avg_sedentary_min,
	ROUND(avg_sedentary_min / 60,2) AS avg_sedentary_hour,
	avg_calories,
	CASE WHEN avg_steps < 5000 THEN 'Sedentary'
		 WHEN avg_steps < 8000 THEN 'Lightly Active'
		 WHEN avg_steps < 10000 THEN 'Fairly Active'
		 WHEN avg_steps >= 10000 THEN 'Very Active'
		 ELSE 'N/A'
	END AS user_segment
FROM user_summary;

--============================================================
-- Temporality
--============================================================

-- Activity Days
SELECT 
	DATENAME(WEEKDAY, ActivityDate) AS week_day,
	DATEPART(WEEKDAY, ActivityDate) AS day_number,
	ROUND(AVG(CAST(TotalSteps AS FLOAT)),2) AS avg_steps,
	ROUND(AVG(CAST(Calories AS FLOAT)),2) AS avg_calories
FROM silver.dailyActivity_merged
GROUP BY DATENAME(WEEKDAY, ActivityDate), DATEPART(WEEKDAY, ActivityDate)
ORDER BY day_number;

-- Peak Activity
WITH peak_activity AS (
SELECT 
	i.Id,
	DATENAME(WEEKDAY, i.ActivityHour) AS Activity_Day,
	DATEPART(WEEKDAY, i.ActivityHour) AS Day_Number,
	DATEPART(HOUR, i.ActivityHour) AS Activity_Hour,
	i.TotalIntensity,
	s.StepTotal,
	c.Calories
FROM silver.hourlyIntensities AS i
LEFT JOIN silver.hourlySteps AS s
ON i.Id = s.Id AND i.ActivityHour = s.ActivityHour
LEFT JOIN silver.hourlyCalories AS c
ON i.Id = c.Id AND i.ActivityHour = c.ActivityHour
)

SELECT 
	Activity_Day,
	Day_Number,
	Activity_Hour,
	ROUND(AVG(CAST(TotalIntensity AS FLOAT)),2) AS avg_intensity,
	ROUND(AVG(CAST(StepTotal AS FLOAT)),2) AS avg_steps,
	ROUND(AVG(CAST(Calories AS FLOAT)),2) AS avg_calories
FROM peak_activity
GROUP BY Activity_Day, Day_Number, Activity_Hour
ORDER BY avg_intensity DESC;

-- Peak Hours
WITH peak_activity AS (
SELECT 
	i.Id,
	DATENAME(WEEKDAY, i.ActivityHour) AS Activity_Day,
	DATEPART(WEEKDAY, i.ActivityHour) AS Day_Number,
	DATEPART(HOUR, i.ActivityHour) AS Activity_Hour,
	i.TotalIntensity,
	s.StepTotal,
	c.Calories
FROM silver.hourlyIntensities AS i
LEFT JOIN silver.hourlySteps AS s
ON i.Id = s.Id AND i.ActivityHour = s.ActivityHour
LEFT JOIN silver.hourlyCalories AS c
ON i.Id = c.Id AND i.ActivityHour = c.ActivityHour
)

SELECT 
	Activity_Hour,
	ROUND(AVG(CAST(TotalIntensity AS FLOAT)),2) AS avg_intensity,
	ROUND(AVG(CAST(StepTotal AS FLOAT)),2) AS avg_steps,
	ROUND(AVG(CAST(Calories AS FLOAT)),2) AS avg_calories
FROM peak_activity
GROUP BY Activity_Hour
ORDER BY avg_intensity DESC;

-- Activity vs Sleep
SELECT 
	s.Id,
	ROUND(AVG(CAST(d.TotalSteps AS FLOAT)),2) AS avg_steps,
	ROUND(AVG(CAST(d.VeryActiveMinutes AS FLOAT)),2) AS avg_active_min,
	ROUND(AVG(CAST(d.SedentaryMinutes AS FLOAT)),2) AS avg_sedentary_min,
	ROUND(AVG(CAST(d.Calories AS FLOAT)),2) AS avg_calories,
	ROUND(AVG(CAST(s.TotalMinutesAsleep AS FLOAT)),2) AS avg_min_asleep,
	ROUND(AVG(CAST(s.TotalTimeInBed - s.TotalMinutesAsleep AS FLOAT)),2) AS avg_min_awake,
	ROUND(AVG(CAST(s.TotalTimeInBed AS FLOAT)),2) AS avg_time_in_bed,
	ROUND(AVG(CAST(s.TotalMinutesAsleep AS FLOAT) / s.TotalTimeInBed)*100, 2) AS sleep_efficiency_pct
FROM silver.sleepDay AS s
LEFT JOIN silver.dailyActivity_merged AS d 
ON d.Id = s.Id AND d.ActivityDate = s.SleepDay
GROUP BY s.Id
ORDER BY avg_steps DESC;

--============================================================
-- Adoption rate
--============================================================

SELECT 
	'Activity Tracking' AS feature_name,
	COUNT(DISTINCT Id) AS active_users,
	ROUND(CAST(COUNT(DISTINCT Id) AS FLOAT) / 33, 2) AS adoption_rate_pct
FROM silver.dailyActivity_merged

UNION ALL

SELECT 
	'Sleep Tracking' AS feature_name,
	COUNT(DISTINCT Id) AS active_users,
	ROUND(CAST(COUNT(DISTINCT Id) AS FLOAT) / 33, 2) AS adoption_rate_pct
FROM silver.sleepDay

UNION ALL

SELECT 
	'Heart rate Monitoring' AS feature_name,
	COUNT(DISTINCT Id) AS active_users,
	ROUND(CAST(COUNT(DISTINCT Id) AS FLOAT) / 33, 2) AS adoption_rate_pct
FROM silver.heartrate_day

UNION ALL

	SELECT 
	'Weight Logging' AS feature_name,
	COUNT(DISTINCT Id) AS active_users,
	ROUND(CAST(COUNT(DISTINCT Id) AS FLOAT) / 33, 2) AS adoption_rate_pct
FROM silver.weightLogInfo;
