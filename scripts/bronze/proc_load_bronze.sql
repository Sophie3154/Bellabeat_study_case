/*
======================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
======================================================
Script Purpose:
	This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze table before loading data.
    - Uses the 'BULK INSERT' command to load data from CSV files to bronze tables.

Parameters:
    None.
    This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
======================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME, -- Track ETL duration
    @batch_start_time DATETIME, @batch_end_time DATETIME; -- Track total load duration
    BEGIN TRY -- Handle errors
        PRINT'========================================';
        PRINT 'Loading Bronze Layer';
        PRINT'========================================';

	-- Inserting Data Into: bronze.dailyActivity_merged
	-- First, make the table empty
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.dailyActivity_merged';
        TRUNCATE TABLE bronze.dailyActivity_merged;

	PRINT '>> Inserting Data Into: bronze.dailyActivity_merged';
	BULK INSERT bronze.dailyActivity_merged FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\dailyActivity_clean.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	 SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';
	
	-- Inserting Data Into: bronze.minuteCaloriesNarrow
	 SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.minuteCaloriesNarrow';
        TRUNCATE TABLE bronze.minuteCaloriesNarrow;

	PRINT '>> Inserting Data Into: bronze.minuteCaloriesNarrow';
	BULK INSERT bronze.minuteCaloriesNarrow FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\minuteCaloriesNarrow_cleaned.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';

	-- Inserting Data Into: bronze.weightLogInfo
	SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.weightLogInfo';
        TRUNCATE TABLE bronze.weightLogInfo;

	PRINT '>> Inserting Data Into: bronze.weightLogInfo';
	BULK INSERT bronze.weightLogInfo FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\weightLogInfo.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';

	-- Inserting Data Into: bronze.minuteMETsNarrow
	SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.minuteMETsNarrow';
        TRUNCATE TABLE bronze.minuteMETsNarrow;

	PRINT '>> Inserting Data Into: bronze.minuteMETsNarrow';
	BULK INSERT bronze.minuteMETsNarrow FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\minuteMETsNarrow.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';
	
	-- Inserting Data Into: bronze.hourlyCalories
	SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.hourlyCalories';
        TRUNCATE TABLE bronze.hourlyCalories;

	PRINT '>> Inserting Data Into: bronze.hourlyCalories';
	BULK INSERT bronze.hourlyCalories FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\hourlyCalories.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';
	
	-- Inserting Data Into: bronze.heartrate_seconds
	SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.heartrate_seconds';
        TRUNCATE TABLE bronze.heartrate_seconds;

	PRINT '>> Inserting Data Into: bronze.heartrate_seconds';
	BULK INSERT bronze.heartrate_seconds FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\heartrate_seconds.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';

	-- Inserting Data Into: bronze.minuteSleep
	SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.minuteSleep';
        TRUNCATE TABLE bronze.minuteSleep;

	PRINT '>> Inserting Data Into: bronze.minuteSleep';
	BULK INSERT bronze.minuteSleep FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\minuteSleep.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';

	-- Inserting Data Into: bronze.hourlyIntensities
	SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.hourlyIntensities';
        TRUNCATE TABLE bronze.hourlyIntensities;

	PRINT '>> Inserting Data Into: bronze.hourlyIntensities';
	BULK INSERT bronze.hourlyIntensities FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\hourlyIntensities.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';
	
	-- Inserting Data Into: bronze.hourlySteps
	SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.hourlySteps';
        TRUNCATE TABLE bronze.hourlySteps;

	PRINT '>> Inserting Data Into: bronze.hourlySteps';
	BULK INSERT bronze.hourlySteps FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\hourlySteps.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';

	-- Inserting Data Into: bronze.minuteStepsNarrow
	SET @start_time = GETDATE();
			PRINT '>> Truncating Table: bronze.minuteStepsNarrow';
			TRUNCATE TABLE bronze.minuteStepsNarrow;

	PRINT '>> Inserting Data Into: bronze.minuteStepsNarrow';
	BULK INSERT bronze.minuteStepsNarrow FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\minuteStepsNarrow.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';

	-- Inserting Data Into: bronze.minuteIntensitiesNarrow
	SET @start_time = GETDATE();
			PRINT '>> Truncating Table:  bronze.minuteIntensitiesNarrow';
			TRUNCATE TABLE  bronze.minuteIntensitiesNarrow;

	PRINT '>> Inserting Data Into: bronze.minuteIntensitiesNarrow';
	BULK INSERT bronze.minuteIntensitiesNarrow FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\minuteIntensitiesNarrow.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
			PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
			PRINT '-----------------------------';

	-- Inserting Data Into: bronze.sleepDay
	SET @start_time = GETDATE();
			PRINT '>> Truncating Table:  bronze.sleepDay';
			TRUNCATE TABLE  bronze.sleepDay;

	PRINT '>> Inserting Data Into: bronze.sleepDay';
	BULK INSERT bronze.sleepDay FROM 'C:\Users\Theo\Documents\mita\Objectif 2026\Projets\FitBit\fitbit\clean\sleepDay.csv'
	WITH 
	(
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',', 
		ROWTERMINATOR = '0x0a',
		CODEPAGE = '65001',
		TABLOCK
	);

	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '-----------------------------';

	SET @batch_end_time = GETDATE();
        PRINT '==================================================';
        PRINT 'Loading Bronze Layer is Completed';
        PRINT '>> Total Load Duration: ' + CAST(DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '==================================================';

    
    END TRY
    BEGIN CATCH
        PRINT '==================================================';
        PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
        PRINT 'Error Message' + ERROR_MESSAGE();
        PRINT 'Error Number' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State' + CAST(ERROR_STATE() AS NVARCHAR);
        PRINT '==================================================';
    END CATCH
END
