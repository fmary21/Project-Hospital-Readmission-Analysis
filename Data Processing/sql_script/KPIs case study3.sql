===============================================================================================;
              /* TABLE */
===============================================================================================;

SELECT *
  FROM [Internship_Risk_Prediction].[dbo].[diabetic_data];
================================================================================================;
/*Answering BUSINESS QUESTIONS:
10 KPIs for Hospital Readmission Analysis Project.*/

================================================================================================;
/* How many hospital encounters are recorded? */
------------------------------------------------------------------------------------------------
   SELECT
    COUNT(*) AS Total_Encounters
FROM dbo.diabetic_data;

------------------------------------------------------------------------------------------------
  /*How many different patients visited the hospital? */
------------------------------------------------------------------------------------------------
  SELECT
    COUNT(DISTINCT patient_nbr) AS Total_Patients
FROM dbo.diabetic_data;

-------------------------------------------------------------------------------------------------
 /* What percentage of hospital encounters were followed by readmission within 30 days? */
-------------------------------------------------------------------------------------------------
 SELECT
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = '<30' THEN 1
            ELSE 0
        END
    ) AS Readmitted_Within_30_Days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = '<30' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Readmission_Rate
FROM dbo.diabetic_data;

------------------------------------------------------------------------------------------
   /* What percentage of encounters were followed by readmission after 30 days? */
------------------------------------------------------------------------------------------
  SELECT
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = '>30' THEN 1
            ELSE 0
        END
        ) AS Readmitted_After_30_Days,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = '>30' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
        ) AS Later_Readmission_Rate
   FROM dbo.diabetic_data;
------------------------------------------------------------------------------
/* What percentage of encounters did not result in readmission?*/
------------------------------------------------------------------------------
SELECT
    COUNT(*) AS Total_Encounters,
    SUM(
        CASE
            WHEN readmitted = 'NO' THEN 1
            ELSE 0
        END
    ) AS No_Readmission,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted = 'NO' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS No_Readmission_Rate
FROM dbo.diabetic_data;
------------------------------------------------------------------------------------------------------
/*What percentage of hospital encounters resulted in readmission, regardless of when? */
------------------------------------------------------------------------------------------------------
  SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN readmitted IN ('<30', '>30')
                THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Any_Readmission_Rate
FROM dbo.diabetic_data;

--------------------------------------------------------------------------------------------------
/*On average, how many days do patients spend in the hospital per encounter? */
--------------------------------------------------------------------------------------------
SELECT
    ROUND(
        AVG(
            TRY_CONVERT(
                FLOAT,
                time_in_hospital
            )
        ),
        2
    ) AS Average_Hospital_Stay
FROM dbo.diabetic_data;

--------------------------------------------------------------
  /*the average hospital stay by readmission outcome: */
--------------------------------------------------------------
  SELECT
    readmitted,
    ROUND(
        AVG(TRY_CONVERT(FLOAT, time_in_hospital)),
        2
    ) AS Average_Hospital_Stay
FROM dbo.diabetic_data
GROUP BY readmitted;
----------------------------------------------------------------------------------------------
/* How many medications are recorded per hospital encounter on average? */
----------------------------------------------------------------------------------------------
SELECT
    ROUND(
        AVG(TRY_CONVERT(FLOAT, num_medications)),
        2
    ) AS Average_Medications

FROM dbo.diabetic_data;

-----------------------------------------------------------------------------------------------
/* What percentage of unique patients have two or more hospital encounters? */
-----------------------------------------------------------------------------------------------
WITH Patient_Visits AS (
    SELECT
        patient_nbr,
        COUNT(*) AS Visit_Count
    FROM dbo.diabetic_data
    GROUP BY patient_nbr
)
SELECT
    COUNT(*) AS Total_Patients,
    SUM(
        CASE
            WHEN Visit_Count >= 2 THEN 1
            ELSE 0
        END
    ) AS Repeat_Patients,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Visit_Count >= 2 THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS Repeat_Patient_Share
FROM Patient_Visits;

--------------------------------------------------------------------
/* What percentage of unique patients had at least one encounter
 marked as readmitted within 30 days? */
--------------------------------------------------------------------
 WITH Patient_Readmissions AS (
    SELECT
        patient_nbr,
        MAX(
            CASE
                WHEN readmitted = '<30' THEN 1
                ELSE 0
            END
        ) AS Had_30_Day_Readmission
    FROM dbo.diabetic_data
    GROUP BY patient_nbr
)
SELECT
    COUNT(*) AS Total_Patients,
    SUM(Had_30_Day_Readmission)
        AS Patients_Readmitted_Within_30_Days,
    ROUND(
        100.0 * SUM(Had_30_Day_Readmission)
        / NULLIF(COUNT(*), 0),
        2
    ) AS Patient_Readmission_Rate
FROM Patient_Readmissions;

-----------------------------------------------------------
