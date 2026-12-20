# Bellabeat Smart Device Usage Analysis: Driving User Retention & Wellness Engagement

![Python](https://shields.io)
![SQL](https://shields.io)
![Pandas](https://shields.io)
![Matplotlib](https://shields.io)
![Seaborn](https://shields.io)

## Project Overview
**Bellabeat** is a high-tech manufacturer of health-focused smart products designed for women. The goal of this end-to-end case study is to process and analyze smart device fitness data (**34 unique users** over a 31-day period) to uncover daily activity rhythms, sleep patterns, and feature adoption rates, translating these insights into actionable growth and product strategies for the Bellabeat marketing team.

* **Step 1 — Python Data Cleaning:** [View Cleaning Script/Notebook](scripts/bronze/FitBit_Cleaning.ipynb)
* **Step 2 — SQL Medallion Architecture:**

   [View SQL Bronze Layer](scripts/bronze)

  [View SQL Silver Layer](scripts/silver)

  [View SQL Gold Layer](scripts/gold)
* **Step 3 — SQL Window Functions Analysis:** [View Window Functions Analysis](scripts/advanced_analytics/window_functions_analysis.sql)
* **Step 4 — Python EDA & Statistical Analysis:** [View Analysis Notebook](scripts/eda_&_correlation/FitBit_EDA_&_Correlations.ipynb)
* **Data Source:** [FitBit Fitness Tracker Data](https://www.kaggle.com/datasets/pauxloo/fitbit-fitness-tracker-data-by-mbius) (CC0: Public Domain, made available via Mobius)

---

## End-to-End Data Pipeline (Python > SQL Medallion > Python)
To guarantee data integrity, traceability, and clean analytical modeling, the project follows a three-stage workflow:

1. **Initial Data Cleaning & Formatting (Python):**
   * Parsed string timestamps into standardized `datetime` formats across daily, hourly, sleep, heart rate, and weight datasets.
   * Audited and handled missing values, duplicate records, and statistical outliers prior to database ingestion.
2. **Data Warehousing via Medallion Architecture (SQL):**
   * **Bronze Layer:** Ingested the pre-cleaned tables as raw relational source tables.
   * **Silver Layer:** Modeled cleaned tables across three time granularities (**Minutes**, **Hours**, and **Days**), enforced composite join keys (`Id + Datetime`), and pre-aggregated high-frequency `heartrate_seconds` records into hourly (`heartrate_hour`) and daily (`heartrate_day`) tables to enable seamless cross-service joins.
   
   ![image](https://github.com/Sophie3154/Bellabeat_study_case/blob/main/images/Silver%20Layer%20Data%20Model%20%26%20Join%20Architecture.png)

   * **Gold Layer:** Built five business-ready aggregated tables optimized for downstream analytics:

     1) **Day-of-Week Trends:** Average steps and calories burned broken down by weekday.
     2) **Sleep Quality & Daily Activity:** User-level sleep efficiency percentages paired with daily activity, sedentary time, and sleep duration averages.
     3) **Feature Adoption:** Active user counts and overall adoption rates across all four tracking services (Activity, Sleep, Heart Rate, and Weight).
     4) **Activity-Level Segmentation:** User-level profiles categorizing participants by activity intensity, steps, active/sedentary hours, and caloric expenditure.
     5) **Hourly Peak Windows:** Hour-by-hour averages for intensity, steps, and calories to identify daily activity peaks and slumps.

3. **Exploratory Data Analysis & Correlations (Python):**
   * Queried the curated **Silver** and **Gold** layers back into Python (`Pandas`, `Matplotlib`, `Seaborn`) to perform distribution analyses, hourly intensity heatmaps, linear regression modeling (`Sedentary Time vs. Sleep`), and 31-day user engagement segmentation.

---

## Core Analytical Takeaways

### 1. Sedentary Lifestyle Dominates Daily Routines
* Users spend the vast majority of their day sedentary (~16.5 hours on average), while overall daily step counts and moderate-to-vigorous activity fall short of standard wellness targets.

### 2. Predictable Daily Activity Windows & The 3:00 PM Slump
* Activity follows a clear circadian rhythm with two distinct daily peaks: **12:00 PM** (lunchtime movement: 520.9 avg. steps) and **6:00 PM – 7:00 PM** (after-work routines/workouts, peaking at **7:00 PM** with 528.9 steps and 19.2 intensity).
* A sharp dip occurs at **3:00 PM** (390.5 steps), highlighting a critical mid-afternoon sedentary stretch.

 ![image](https://github.com/Sophie3154/Bellabeat_study_case/blob/main/images/Peak%20Activity.png)

### 3. Sedentary Time Directly Impacts Sleep Duration
* Statistical correlation analysis revealed a negative relationship between sedentary minutes and sleep duration, pinpointing a **tipping point around ~730 sedentary minutes (~12.2 hours)**: beyond this threshold, average sleep drops below the recommended **7-hour mark**.

 ![image](https://github.com/Sophie3154/Bellabeat_study_case/blob/main/images/Sedentary%20minutes%20vs%20Total%20minutes%20asleep.png)

### 4. Automation Drives Feature Adoption & Long-Term Retention
* **Macro Feature Adoption (SQL Gold Layer — `n = 33` active users):**

| Feature Name | Active Users | Adoption Rate |
| :--- | :---: | :---: |
| **Activity Tracking** | 33 | 100% |
| **Sleep Tracking** | 24 | 73% |
| **Heart Rate Monitoring** | 14 | 42% |
| **Weight Logging** | 11 | 33% |

* **31-Day Engagement Frequency (Python EDA & Correlation, `n = 34` total users):**
  * Passive, automatic tracking achieves strong retention (**73.5%** *High* engagement for daily activity), whereas manual data entry causes massive drop-off (**67.6%** *Non-users* and **0.0%** *High* engagement for weight logging).
  * Nighttime wear is inconsistent (**35.3%** *High* engagement vs. **29.4%** *Non-users*), showing that while 73% try sleep tracking, less than half maintain it consistently due to physical discomfort or bedtime forgetfulness.
  * *Data Integrity Note:* Combining all datasets revealed **34 unique users** (vs. 33 in daily activity); **ID `2891001357`** logged a single weight entry and never used any other service, illustrating immediate post-purchase churn.

 ![image](https://github.com/Sophie3154/Bellabeat_study_case/blob/main/images/User%20Engagement.png)
---

## Strategic Marketing Recommendations

| Target Area | Recommended Action | Bellabeat Product Alignment |
| :--- | :--- | :--- |
| **1. Countering the 3:00 PM Slump & Sedentary Threshold** | Introduce a **"3:00 PM Reset" smart nudge** encouraging a 5-minute walk or stretch, paired with a daily **"Sedentary Budget" alert** before users cross the ~730-minute threshold that harms sleep. | **Bellabeat App** & **Time** (Wellness Watch) |
| **2. Capturing Peak Evening Motivation** | Launch guided 15–20 minute workout challenges and hydration reminders right before **5:00 PM**, capitalizing on the window when users are already most active. | **Bellabeat App** & **Spring** (Smart Water Bottle) |
| **3. Improving Overnight Sleep Retention** | Market lightweight, screen-free form factors as a **"second-skin" sleep tracker**, highlighting superior comfort over bulky wristwatches so users wear their device 24/7. | **Bellabeat Leaf** (Clip/Necklace/Bracelet) |
| **4. Eliminating Manual Tracking Friction** | Integrate automatic Bluetooth/Wi-Fi syncing with third-party smart scales and implement guided **first-week onboarding milestones** to prevent immediate post-purchase churn. | **Bellabeat App Ecosystem** |

---

## Limitations & Next Steps
* **Sample Size & Demographics:** The dataset covers a small sample (**34 users**) over 31 days without demographic metadata (age, gender, location). Because Bellabeat specifically targets women, future internal research should integrate menstrual cycle tracking and demographic segmentation.
* **Next Steps:** Run A/B tests on the **3:00 PM movement notification** and **first-week onboarding flow** to measure direct improvements in daily active minutes and 30-day retention rates.

---

## Author
**Shamita Badouraly** — Junior Data Analyst | Healthcare Background  
[LinkedIn](https://www.linkedin.com/in/shamita-b-7701b22bb) | [Kaggle](https://www.kaggle.com/sophiebad)

