-- Top 3 users in each segment
SELECT *
FROM (
SELECT
	Id,
	avg_steps,
	avg_active_min,
	avg_active_hour,
	avg_sedentary_min,
	avg_sedentary_hour,
	avg_calories,
	user_segment,
	DENSE_RANK() OVER(PARTITION BY user_segment ORDER BY avg_active_min DESC) AS user_rank
FROM gold.user_segmentation
)t
WHERE user_rank <= 3;

-- 7-day moving average steps
SELECT
	Id,
	ActivityDate,
	TotalSteps,
	ROUND(AVG(CAST(TotalSteps AS FLOAT)) OVER(PARTITION BY Id ORDER BY ActivityDate ROWS BETWEEN 6 PRECEDING AND CURRENT ROW),2) AS rolling_7d_avg_steps
FROM silver.dailyActivity_merged;

-- Comparison of average minutes asleep against the overall average
SELECT
	Id,
	avg_min_asleep,
	ROUND(AVG(avg_min_asleep) OVER(),2) AS avg_overall_min_asleep,
	ROUND(avg_min_asleep - AVG(avg_min_asleep) OVER(),2) AS min_asleep_vs_overall
FROM gold.activity_vs_sleep;
