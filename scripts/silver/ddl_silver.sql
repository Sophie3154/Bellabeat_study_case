/*
=======================================================================================
DDL Script: Create Silver Tables
=======================================================================================
Script Purpose:
	This script creates tables in the 'silver' schema, dropping existing tables
    if they already exist.
    Run this script to re-define the DDL structure of 'silver' tables.
=======================================================================================
*/

-- silver.dailyActivity_merged table creation
IF OBJECT_ID('silver.minuteMETsNarrow', 'U') IS NOT NULL
    DROP TABLE silver.minuteMETsNarrow;

CREATE TABLE silver.minuteMETsNarrow (
    Id BIGINT NOT NULL,
	ActivityMinute DATETIME2,
	METs INT,
	Activity_Level VARCHAR(30)
);

-- silver.dailyActivity_merged table creation
IF OBJECT_ID('silver.dailyActivity_merged', 'U') IS NOT NULL
    DROP TABLE silver.dailyActivity_merged;

CREATE TABLE silver.dailyActivity_merged (
    Id BIGINT NOT NULL,
	ActivityDate DATE NOT NULL,
	TotalSteps INT,
	TotalDistance FLOAT,
    TrackerDistance FLOAT,
    LoggedActivitiesDistance FLOAT,
    VeryActiveDistance FLOAT,
    ModeratelyActiveDistance FLOAT,
    LightActiveDistance FLOAT,
    SedentaryActiveDistance FLOAT,
    VeryActiveMinutes INT,
    FairlyActiveMinutes INT,
    LightlyActiveMinutes INT,
    SedentaryMinutes INT,
    Calories INT
);

-- silver.heartrate_day table creation
IF OBJECT_ID('silver.heartrate_day', 'U') IS NOT NULL
    DROP TABLE silver.heartrate_day;

CREATE TABLE silver.heartrate_day (
    Id BIGINT NOT NULL,
	ActivityDate DATE,
	avg_heartrate FLOAT,
	min_heartrate INT,
	max_heartrate INT
);

-- silver.heartrate_hour table creation
IF OBJECT_ID('silver.heartrate_hour', 'U') IS NOT NULL
    DROP TABLE silver.heartrate_hour;

CREATE TABLE silver.heartrate_hour (
    Id BIGINT NOT NULL,
    ActivityHour DATETIME2,
	avg_heartrate_hour FLOAT,
	min_heartrate_hour INT,
	max_heartrate_hour INT
);

-- silver.hourlyCalories table creation
IF OBJECT_ID('silver.hourlyCalories', 'U') IS NOT NULL
    DROP TABLE silver.hourlyCalories;

CREATE TABLE silver.hourlyCalories (
    Id BIGINT NOT NULL,
    ActivityHour DATETIME2,
    Calories INT
);

-- silver.hourlyIntensities table creation
IF OBJECT_ID('silver.hourlyIntensities', 'U') IS NOT NULL
    DROP TABLE silver.hourlyIntensities;

CREATE TABLE silver.hourlyIntensities (
    Id BIGINT NOT NULL,
    ActivityHour DATETIME2,
    TotalIntensity INT,
	AverageIntensity FLOAT
);

-- silver.hourlySteps table creation
IF OBJECT_ID('silver.hourlySteps', 'U') IS NOT NULL
    DROP TABLE silver.hourlySteps;

CREATE TABLE silver.hourlySteps (
    Id BIGINT NOT NULL,
    ActivityHour DATETIME2,
	StepTotal INT
);

-- silver.minuteCaloriesNarrow table creation
IF OBJECT_ID('silver.minuteCaloriesNarrow', 'U') IS NOT NULL
    DROP TABLE silver.minuteCaloriesNarrow;

CREATE TABLE silver.minuteCaloriesNarrow (
    Id BIGINT NOT NULL,
	ActivityMinute DATETIME2,
	Calories FLOAT
);

-- silver.minuteIntensitiesNarrow table creation
IF OBJECT_ID('silver.minuteIntensitiesNarrow', 'U') IS NOT NULL
    DROP TABLE silver.minuteIntensitiesNarrow;

CREATE TABLE silver.minuteIntensitiesNarrow (
    Id BIGINT NOT NULL,
    ActivityMinute DATETIME2,
	Intensity INT,
    Activity_Level VARCHAR(30)
);

-- silver.minuteSleep table creation
IF OBJECT_ID('silver.minuteSleep', 'U') IS NOT NULL
    DROP TABLE silver.minuteSleep;

CREATE TABLE silver.minuteSleep (
    Id BIGINT NOT NULL,
    date_min DATETIME2,
	sleep_state INT,
	sleep_category VARCHAR(30),
	logId BIGINT NOT NULL
);

-- silver.minuteStepsNarrow table creation
IF OBJECT_ID('silver.minuteStepsNarrow', 'U') IS NOT NULL
    DROP TABLE silver.minuteStepsNarrow;

CREATE TABLE silver.minuteStepsNarrow (
    Id BIGINT NOT NULL,
    ActivityMinute DATETIME2,
	Steps INT
);

-- silver.sleepDay table creation
IF OBJECT_ID('silver.sleepDay', 'U') IS NOT NULL
    DROP TABLE silver.sleepDay;

CREATE TABLE silver.sleepDay (
    Id BIGINT NOT NULL,
    SleepDay DATETIME2,
	TotalSleepRecords INT,
	TotalMinutesAsleep INT,
	TotalTimeInBed INT
);

-- silver.weightLogInfo table creation
IF OBJECT_ID('silver.weightLogInfo', 'U') IS NOT NULL
    DROP TABLE silver.weightLogInfo;

CREATE TABLE silver.weightLogInfo (
	Id BIGINT NOT NULL,
	Log_Date DATETIME2,
	WeightKg FLOAT,
	WeightPounds FLOAT,
	BMI FLOAT,
    BMI_category VARCHAR(30),
	IsManualReport VARCHAR(30),
	LogId BIGINT NOT NULL
);
