/* CLINIC OPERATIONS & THROUGHPUT ANALYSIS
Author: Adithya Enakula
Description: 
   SQL script to diagnose patient wait time bottlenecks.
   1. Temporal Analysis: Identifies high-friction time windows (Heatmap data).
   2. Categorical Analysis: Isolates the specific appointment types causing delays.
*/

-- =======================================================
-- ANALYSIS 1: TEMPORAL BOTTLENECK DISCOVERY (The Heatmap)
-- Objective: Find the specific Day/Hour combinations where wait times spike.
-- =======================================================

SELECT 
    Day_of_Week,
    EXTRACT(HOUR FROM Appt_Time) AS Hour_of_Day,
    COUNT(*) AS Total_Appointments,
    ROUND(AVG(Delay_Minutes), 1) AS Avg_Wait_Time
FROM 
    clinic_appointments
GROUP BY 
    Day_of_Week, 
    EXTRACT(HOUR FROM Appt_Time)
ORDER BY 
    -- Custom sort to force Monday to appear first
    CASE 
        WHEN Day_of_Week = 'Monday' THEN 1
        WHEN Day_of_Week = 'Tuesday' THEN 2
        WHEN Day_of_Week = 'Wednesday' THEN 3
        WHEN Day_of_Week = 'Thursday' THEN 4
        WHEN Day_of_Week = 'Friday' THEN 5
    END,
    Hour_of_Day;


-- =======================================================
-- ANALYSIS 2: ROOT CAUSE INVESTIGATION
-- Objective: Determine if specific visit types are driving the delay.
-- =======================================================

SELECT 
    Visit_Type,
    COUNT(*) AS Visit_Volume,
    ROUND(AVG(Delay_Minutes), 1) AS Avg_Wait_Time,
    ROUND(MAX(Delay_Minutes), 1) AS Max_Wait_Time
FROM 
    clinic_appointments
GROUP BY 
    Visit_Type
ORDER BY 
    Avg_Wait_Time DESC;

/* INSIGHTS GENERATED:
1. "New Patient" visits have an average wait time of ~28 minutes.
2. The highest friction occurs on Monday/Tuesday between 9:00 AM - 11:00 AM.
3. Recommendation: Restrict New Patient bookings to PM slots.
*/