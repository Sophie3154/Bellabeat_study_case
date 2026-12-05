/*
=======================================================================================
Stored Procedure: Load Silver Layer (Bronze -> Silver)
=======================================================================================
Script Purpose:
	This stored procedure performs the ETL (Extract, Transform, Load) process to
	populate the 'silver' schema tables from the 'bronze' schema.
Actions performed:
	- Truncates Silver tables.
	- Inserts transformed and cleaned data from Bronze into Silver tables.

Parameters:
    None.
    This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC silver.load_silver;
=======================================================================================
*/

CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME,
    @batch_start_time DATETIME, @batch_end_time DATETIME; 
    BEGIN TRY
        PRINT'========================================';
        PRINT 'Loading Silver Layer';
        PRINT'========================================';

        PRINT'----------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT'----------------------------------------';
   
    SET @start_time = GETDATE();
	PRINT '>> Truncating Table: silver.minuteMETsNarrow';
	TRUNCATE TABLE silver.minuteMETsNarrow;
	PRINT '>> Inserting Data Into: silver.minuteMETsNarrow';

	INSERT INTO silver.minuteMETsNarrow (
			Id,
			ActivityMinute,
			METs,
			Activity_Level
	)
	
	SELECT *,
  	CASE WHEN METs <= 1.0 THEN 'Rest'
    		 WHEN METs < 3 THEN 'Light Activity'
    		 WHEN METs < 6 THEN 'Moderate Activity'
    		 ELSE 'High-Intensity Activity'
  	END AS Activity_Level
	FROM (
		SELECT 
			Id,
			ActivityMinute,
			CAST(METs AS FLOAT) /10 AS METs
		FROM bronze.minuteMETsNarrow
		WHERE METs > 0)t;

	SET @end_time = GETDATE();
    PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
    PRINT '-----------------------------';

	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: silver.dailyActivity_merged';
	TRUNCATE TABLE silver.dailyActivity_merged;
	PRINT '>> Inserting Data Into: silver.dailyActivity_merged';

	INSERT INTO silver.dailyActivity_merged (
			Id,
			ActivityDate  ,
			TotalSteps,
			TotalDistance,
			TrackerDistance,
			LoggedActivitiesDistance,
			VeryActiveDistance,
			ModeratelyActiveDistance,
			LightActiveDistance,
			SedentaryActiveDistance,
			VeryActiveMinutes,
			FairlyActiveMinutes,
			LightlyActiveMinutes,
			SedentaryMinutes,
			Calories
	)

	SELECT 
			Id,
			ActivityDate,
			TotalSteps,
			TotalDistance,
			TrackerDistance,
			LoggedActivitiesDistance,
			VeryActiveDistance,
			ModeratelyActiveDistance,
			LightActiveDistance,
			SedentaryActiveDistance,
			VeryActiveMinutes,
			FairlyActiveMinutes,
			LightlyActiveMinutes,
			SedentaryMinutes,
			Calories
	FROM bronze.dailyActivity_merged
	WHERE TotalSteps > 0 AND Calories > 0;

	SET @end_time = GETDATE();
    PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
    PRINT '-----------------------------';

	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: silver.heartrate_day';
	TRUNCATE TABLE silver.heartrate_day;
	PRINT '>> Inserting Data Into: silver.heartrate_day';

	INSERT INTO silver.heartrate_day (
			Id,
			ActivityDate,
			avg_heartrate,
			min_heartrate,
			max_heartrate
	)

	SELECT 
		Id,
		CAST(Time_sec AS DATE) AS ActivityDate,
		ROUND(AVG(CAST(Heartrate AS FLOAT)),2) AS avg_heartrate,
		MIN(Heartrate) AS min_heartrate,
		MAX(Heartrate) AS max_heartrate
	FROM bronze.heartrate_seconds
	GROUP BY Id, CAST(Time_sec AS DATE);

	SET @end_time = GETDATE();
    PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
    PRINT '-----------------------------';

	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: silver.heartrate_hour';
	TRUNCATE TABLE silver.heartrate_hour;
	PRINT '>> Inserting Data Into: silver.heartrate_hour';

	INSERT INTO silver.heartrate_hour (
			Id,
			ActivityHour,
			avg_heartrate_hour,
			min_heartrate_hour,
			max_heartrate_hour
	)

	SELECT 
		Id,
		DATETRUNC(hour, Time_sec) AS ActivityHour,
		ROUND(AVG(CAST(Heartrate AS FLOAT)),2) AS avg_heartrate_hour,
		MIN(Heartrate) AS min_heartrate_hour,
		MAX(Heartrate) AS max_heartrate_hour
	FROM bronze.heartrate_seconds
	GROUP BY Id, DATETRUNC(hour, Time_sec);
	
	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '-----------------------------';
	
	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: silver.hourlyCalories';
	TRUNCATE TABLE silver.hourlyCalories;
	PRINT '>> Inserting Data Into: silver.hourlyCalories';

	INSERT INTO silver.hourlyCalories (
			Id,
			ActivityHour,
			Calories
	)

	 SELECT
		  Id,
		  ActivityHour,
		  Calories
   FROM bronze.hourlyCalories;

	  SET @end_time = GETDATE();
	  PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	  PRINT '-----------------------------';

	  SET @start_time = GETDATE();
	  PRINT '>> Truncating Table: silver.hourlyIntensities';
	  TRUNCATE TABLE silver.hourlyIntensities;
	  PRINT '>> Inserting Data Into: silver.hourlyIntensities';

	  INSERT INTO silver.hourlyIntensities (
				Id,
				ActivityHour,
				TotalIntensity,
				AverageIntensity
		)

		SELECT 
  			Id,
  			ActivityHour,
  			TotalIntensity,
  			AverageIntensity
		 FROM bronze.hourlyIntensities;
	
	  SET @end_time = GETDATE();
	  PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	  PRINT '-----------------------------';

	  SET @start_time = GETDATE();
	  PRINT '>> Truncating Table: silver.hourlySteps';
	  TRUNCATE TABLE silver.hourlySteps;
	  PRINT '>> Inserting Data Into: silver.hourlySteps';

	  INSERT INTO silver.hourlySteps (
				Id,
				ActivityHour,
				StepTotal
	  )

	  SELECT 
  		Id,
  		ActivityHour,
  		StepTotal
	  FROM bronze.hourlySteps;

	  SET @end_time = GETDATE();
	  PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	  PRINT '-----------------------------';

	  SET @start_time = GETDATE();
	  PRINT '>> Truncating Table: silver.minuteCaloriesNarrow';
	  TRUNCATE TABLE silver.minuteCaloriesNarrow;
	  PRINT '>> Inserting Data Into: silver.minuteCaloriesNarrow';

	  INSERT INTO silver.minuteCaloriesNarrow (
				Id,
				ActivityMinute,
				Calories
	 )

	 SELECT 
		Id,
		ActivityMinute,
		Calories
	FROM bronze.minuteCaloriesNarrow
	WHERE Calories > 0;

	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '-----------------------------';

	SET @start_time = GETDATE();
	  PRINT '>> Truncating Table: silver.minuteIntensitiesNarrow';
	  TRUNCATE TABLE silver.minuteIntensitiesNarrow;
	  PRINT '>> Inserting Data Into: silver.minuteIntensitiesNarrow';
	
	  INSERT INTO silver.minuteIntensitiesNarrow (
				Id,
				ActivityMinute,
				Intensity,
				Activity_Level
	 )
	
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

	 SET @end_time = GETDATE();
	 PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	 PRINT '-----------------------------';

	  SET @start_time = GETDATE();
	  PRINT '>> Truncating Table: silver.minuteSleep';
	  TRUNCATE TABLE silver.minuteSleep;
	  PRINT '>> Inserting Data Into: silver.minuteSleep';

	  INSERT INTO silver.minuteSleep (
				Id,
				date_min,
				sleep_state,
				sleep_category,
				logId
	  )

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

	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '-----------------------------';

	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: silver.minuteStepsNarrow';
	TRUNCATE TABLE silver.minuteStepsNarrow;
	PRINT '>> Inserting Data Into: silver.minuteStepsNarrow';

	INSERT INTO silver.minuteStepsNarrow (
			Id,
			ActivityMinute,
			Steps
	)

	SELECT 
		Id,
		ActivityMinute,
		Steps
	FROM bronze.minuteStepsNarrow;

	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '-----------------------------';

	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: silver.sleepDay';
	TRUNCATE TABLE silver.sleepDay;
	PRINT '>> Inserting Data Into: silver.sleepDay';

	INSERT INTO silver.sleepDay (
			Id,
			SleepDay,
			TotalSleepRecords,
			TotalMinutesAsleep,
			TotalTimeInBed
	)

	SELECT 
		Id,
		SleepDay,
		TotalSleepRecords,
		TotalMinutesAsleep,
		TotalTimeInBed
	FROM bronze.sleepDay;

	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '-----------------------------';

	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: silver.weightLogInfo';
	TRUNCATE TABLE silver.weightLogInfo;
	PRINT '>> Inserting Data Into: silver.weightLogInfo';

	INSERT INTO silver.weightLogInfo (
			Id,
			Log_Date,
			WeightKg,
			WeightPounds,
			BMI,
			BMI_category,
			IsManualReport,
			LogId
	)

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

	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '-----------------------------';

	SET @batch_end_time = GETDATE();
        PRINT '==================================================';
        PRINT 'Loading Silver Layer is Completed';
        PRINT '>> Total Load Duration: ' + CAST(DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '==================================================';

    END TRY
    
    -- If there is an error
    BEGIN CATCH
        PRINT '==================================================';
        PRINT 'ERROR OCCURED DURING LOADING SILVER LAYER';
        PRINT 'Error Message' + ERROR_MESSAGE();
        PRINT 'Error Number' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State' + CAST(ERROR_STATE() AS NVARCHAR);
        PRINT '==================================================';
    END CATCH
END
