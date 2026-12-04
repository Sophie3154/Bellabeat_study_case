/*
======================================================
DDL Script: Create Bronze Tables
======================================================
Script Purpose:
	This script creates tables in the 'bronze' schema, dropping existing tables
    if they already exist.
    Run this script to re-define the DDL structure of 'bronze' tables.
======================================================
*/

-- bronze.dailyActivity_merged table creation
IF OBJECT_ID ('bronze.dailyActivity_merged', 'U') IS NOT NULL
	DROP TABLE bronze.dailyActivity_merged;

CREATE TABLE bronze.dailyActivity_merged (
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

-- bronze.minuteCaloriesNarrow table creation
IF OBJECT_ID ('bronze.minuteCaloriesNarrow', 'U') IS NOT NULL
    DROP TABLE bronze.minuteCaloriesNarrow;

CREATE TABLE bronze.minuteCaloriesNarrow (
    Id BIGINT NOT NULL,
    ActivityMinute DATETIME2,
    Calories FLOAT
);

-- bronze.weightLogInfo table creation
IF OBJECT_ID ('bronze.weightLogInfo', 'U') IS NOT NULL
    DROP TABLE bronze.weightLogInfo;

CREATE TABLE bronze.weightLogInfo (
    Id BIGINT NOT NULL,
    Log_Date DATETIME2,
    WeightKg FLOAT,
    WeightPounds FLOAT,
    BMI FLOAT,
    IsManualReport VARCHAR(30),
    LogId BIGINT NOT NULL
);

-- bronze.minuteMETsNarrow table creation
IF OBJECT_ID ('bronze.minuteMETsNarrow', 'U') IS NOT NULL
    DROP TABLE bronze.minuteMETsNarrow;

CREATE TABLE bronze.minuteMETsNarrow (
    Id BIGINT NOT NULL,
    ActivityMinute DATETIME2,
    METs INT
);

-- bronze.hourlyCalories table creation
IF OBJECT_ID ('bronze.hourlyCalories', 'U') IS NOT NULL
    DROP TABLE bronze.hourlyCalories;

CREATE TABLE bronze.hourlyCalories (
    Id BIGINT NOT NULL,
    ActivityHour DATETIME2,
    Calories INT
);

-- bronze.heartrate_seconds table creation
IF OBJECT_ID ('bronze.heartrate_seconds', 'U') IS NOT NULL
    DROP TABLE bronze.heartrate_seconds;

CREATE TABLE bronze.heartrate_seconds (
    Id BIGINT NOT NULL,
    Time_sec DATETIME2,
    Heartrate INT
);

-- bronze.minuteSleep table creation
IF OBJECT_ID ('bronze.minuteSleep', 'U') IS NOT NULL
    DROP TABLE bronze.minuteSleep;

CREATE TABLE bronze.minuteSleep (
    Id BIGINT NOT NULL,
    date_min DATETIME2,
    sleep_state INT,
    logId BIGINT NOT NULL
);

-- bronze.hourlyIntensities table creation
IF OBJECT_ID ('bronze.hourlyIntensities', 'U') IS NOT NULL
    DROP TABLE bronze.hourlyIntensities;

CREATE TABLE bronze.hourlyIntensities (
    Id BIGINT NOT NULL,
    ActivityHour DATETIME2,
    TotalIntensity INT,
    AverageIntensity FLOAT
);

-- bronze.hourlySteps table creation
IF OBJECT_ID ('bronze.hourlySteps', 'U') IS NOT NULL
    DROP TABLE bronze.hourlySteps;

CREATE TABLE bronze.hourlySteps (
    Id BIGINT NOT NULL,
    ActivityHour DATETIME2,
    StepTotal INT
);

-- bronze.minuteStepsNarrow table creation
IF OBJECT_ID ('bronze.minuteStepsNarrow', 'U') IS NOT NULL
    DROP TABLE bronze.minuteStepsNarrow;

CREATE TABLE bronze.minuteStepsNarrow (
    Id BIGINT NOT NULL,
    ActivityMinute DATETIME2,
    Steps INT
);

-- bronze.minuteIntensitiesNarrow table creation
IF OBJECT_ID ('bronze.minuteIntensitiesNarrow', 'U') IS NOT NULL
    DROP TABLE bronze.minuteIntensitiesNarrow;

CREATE TABLE bronze.minuteIntensitiesNarrow (
    Id BIGINT NOT NULL,
    ActivityMinute DATETIME2,
    Intensity INT
);

-- bronze.sleepDay table creation
IF OBJECT_ID ('bronze.sleepDay', 'U') IS NOT NULL
    DROP TABLE bronze.sleepDay;

CREATE TABLE bronze.sleepDay (
    Id BIGINT NOT NULL,
    SleepDay DATETIME2,
    TotalSleepRecords INT,
    TotalMinutesAsleep INT,
    TotalTimeInBed INT
);
