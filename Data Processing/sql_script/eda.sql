==========================================================================;
/* Hospital Readmission Analysis Project:
Exploratory Data Analysis (EDA) using SQL. */
==========================================================================;
  /* Business question:
Which age groups have the highest 30-day readmission rates? */
----------------------------------------------------------------------------
SELECT
   age AS Age_Group,
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = '<30' THEN 1
            ELSE 0
        END
    ) AS Readmissions_30_Days,
   ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = '<30' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Readmission_Rate
FROM dbo.diabetic_data
GROUP BY age
ORDER BY Readmission_Rate DESC;
-------------------------------------------------------------------------------
/* Business question:
Does the 30-day readmission rate differ across gender categories? */
-------------------------------------------------------------------------------
SELECT
    gender AS Gender,
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = '<30' THEN 1
            ELSE 0
        END
    ) AS Readmissions_30_Days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = '<30' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Readmission_Rate
FROM dbo.diabetic_data
GROUP BY gender
ORDER BY Readmission_Rate DESC;
-------------------------------------------------------------------------------
/*Business question:
Are longer hospital stays associated with higher readmission rates? */
--------------------------------------------------------------------------------
WITH Hospital_Stay AS (
    SELECT
        CASE
            WHEN TRY_CONVERT(INT, time_in_hospital)
                 BETWEEN 1 AND 3
                THEN '1-3 Days'
            WHEN TRY_CONVERT(INT, time_in_hospital)
                 BETWEEN 4 AND 6
                THEN '4-6 Days'
            WHEN TRY_CONVERT(INT, time_in_hospital)
                 BETWEEN 7 AND 9
                THEN '7-9 Days'
            WHEN TRY_CONVERT(INT, time_in_hospital)
                 BETWEEN 10 AND 14
                THEN '10-14 Days'
            ELSE 'Unknown'
        END AS Stay_Category,
        readmitted
    FROM dbo.diabetic_data
)
SELECT
    Stay_Category,
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = '<30' THEN 1
            ELSE 0
        END
    ) AS Readmissions_30_Days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = '<30' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Readmission_Rate
FROM Hospital_Stay
GROUP BY Stay_Category
ORDER BY Stay_Category;
-------------------------------------------------------------------------
/* Business question:
Are encounters involving patients with more previous inpatient visits
associated with higher readmission rates? */
--------------------------------------------------------------------------
WITH Previous_Visits AS (
    SELECT
        CASE
            WHEN TRY_CONVERT(INT, number_inpatient) = 0
                THEN '0 Visits'
            WHEN TRY_CONVERT(INT, number_inpatient) = 1
                THEN '1 Visit'
            WHEN TRY_CONVERT(INT, number_inpatient) = 2
                THEN '2 Visits'
            WHEN TRY_CONVERT(INT, number_inpatient) >= 3
                THEN '3+ Visits'
            ELSE 'Unknown'
        END AS Visit_Category,
        readmitted
    FROM dbo.diabetic_data
)
SELECT
    Visit_Category,
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = '<30' THEN 1
            ELSE 0
        END
    ) AS Readmissions_30_Days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = '<30' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Readmission_Rate
FROM Previous_Visits
GROUP BY Visit_Category
ORDER BY Visit_Category;

--------------------------------------------------------------------------
/* Business question:
How does the number of medications relate to hospital readmission? */
---------------------------------------------------------------------------
WITH Medication_Groups AS (
    SELECT
        CASE
            WHEN TRY_CONVERT(INT, num_medications)
                 BETWEEN 0 AND 5
                THEN '0-5 Medications'
            WHEN TRY_CONVERT(INT, num_medications)
                 BETWEEN 6 AND 10
                THEN '6-10 Medications'
            WHEN TRY_CONVERT(INT, num_medications)
                 BETWEEN 11 AND 15
                THEN '11-15 Medications'
            WHEN TRY_CONVERT(INT, num_medications) >= 16
                THEN '16+ Medications'
            ELSE 'Unknown'
        END AS Medication_Group,
        readmitted
    FROM dbo.diabetic_data
)
SELECT
    Medication_Group,
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = '<30' THEN 1
            ELSE 0
        END
    ) AS Readmissions_30_Days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = '<30' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Readmission_Rate
FROM Medication_Groups
GROUP BY Medication_Group
ORDER BY Medication_Group;

----------------------------------------------------------------------------------------
/* Business question:
Which hospital admission types are associated with higher 30-day readmission rates? */
----------------------------------------------------------------------------------------
SELECT
    admission_type_id AS Admission_Type,
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = '<30' THEN 1
            ELSE 0
        END
    ) AS Readmissions_30_Days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = '<30' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Readmission_Rate
FROM dbo.diabetic_data
GROUP BY admission_type_id
ORDER BY Readmission_Rate DESC;
-----------------------------------------------------------------

