create database Student_performance_perdiction_model;

use Student_performance_perdiction_model;

create table Student_performance(
StudentID INT AUTO_INCREMENT PRIMARY KEY,
Hours_Studied INT NOT NULL,
Attendance INT NOT NULL,
Parental_Involvement VARCHAR(20) NOT NULL,
Access_to_Resources VARCHAR(20) NOT NULL,
Extracurricular_Activities VARCHAR(10) NOT NULL,
Sleep_Hours INT NOT NULL,
Previous_Scores INT NOT NULL,
Motivation_Level VARCHAR(20) NOT NULL,
Internet_Access VARCHAR(10) NOT NULL,
Tutoring_Sessions INT NOT NULL,
Family_Income VARCHAR(20) NOT NULL,
Teacher_Quality VARCHAR(20) NOT NULL,
School_Type VARCHAR(20) NOT NULL,
Peer_Influence VARCHAR(20) NOT NULL,
Physical_Activity INT NOT NULL,
Learning_Disabilities VARCHAR(10) NOT NULL,
Parental_Education_Level VARCHAR(30) NOT NULL,
Distance_from_Home VARCHAR(20) NOT NULL,
Gender VARCHAR(10) NOT NULL,
Exam_Score INT NOT NULL
);


-- 1. Total Students
SELECT COUNT(*) AS Total_Students
FROM student_performance;

-- 2. Average Exam Score
SELECT ROUND(AVG(Exam_Score),2) AS Average_Score
FROM student_performance;

-- 3. Who are the highest-performing students?
SELECT StudentID,
       Exam_Score
FROM student_performance
ORDER BY Exam_Score DESC
LIMIT 10;

-- 4. Attendance Analysis
-- Which students have attendance below 75%?
SELECT StudentID,
       Attendance,
       Exam_Score
FROM student_performance
WHERE Attendance < 75;

-- 5. Average Score by Gender
SELECT Gender,
       ROUND(AVG(Exam_Score),2) AS Avg_Score
FROM student_performance
GROUP BY Gender;

-- Average Score by Parental Education
SELECT Parental_Education_Level,
       ROUND(AVG(Exam_Score),2) AS Avg_Score
FROM student_performance
GROUP BY Parental_Education_Level
ORDER BY Avg_Score DESC;

-- 7. Average Score by Family Income
SELECT Family_Income,
       ROUND(AVG(Exam_Score),2) AS Avg_Score
FROM student_performance
GROUP BY Family_Income;



-- Teacher Quality Impact
SELECT Teacher_Quality,
       ROUND(AVG(Exam_Score),2) AS Avg_Score
FROM student_performance
GROUP BY Teacher_Quality
ORDER BY Avg_Score DESC;

-- Motivation Level Analysis
SELECT Motivation_Level,
       ROUND(AVG(Exam_Score),2) AS Avg_Score
FROM student_performance
GROUP BY Motivation_Level;

-- 10. Internet Access Analysis
SELECT Internet_Access,
       ROUND(AVG(Exam_Score),2) AS Avg_Score
FROM student_performance
GROUP BY Internet_Access;

-- 11. Top Performing Study Hours
SELECT Hours_Studied,
       ROUND(AVG(Exam_Score),2) AS Avg_Score
FROM student_performance
GROUP BY Hours_Studied
ORDER BY Avg_Score DESC;

-- 12. Student Performance Categories 
SELECT StudentID,
       Exam_Score,
       CASE
            WHEN Exam_Score >= 90 THEN 'Excellent'
            WHEN Exam_Score >= 75 THEN 'Good'
            WHEN Exam_Score >= 50 THEN 'Average'
            ELSE 'Needs Improvement'
       END AS Performance
FROM student_performance;

-- 13. Top 5 Factors by Average Score 
SELECT Access_to_Resources,
       ROUND(AVG(Exam_Score),2) AS Avg_Score
FROM student_performance
GROUP BY Access_to_Resources
ORDER BY Avg_Score DESC;

-- Motivation_Level
SELECT StudentID,
       Motivation_Level,
       RANK() OVER(ORDER BY Motivation_Level DESC) AS Motivation_Level_Rank
FROM student_performance;

-- Teacher_Quality
SELECT StudentID,
       Teacher_Quality,
       RANK() OVER(ORDER BY Teacher_Quality DESC) AS Teacher_Quality_Rank
FROM student_performance;

-- Family_Income
SELECT StudentID,
       Exam_Score,
       RANK() OVER(ORDER BY Family_Income DESC) AS Family_Income_Rank
FROM student_performance;

-- Parental_Involvement
SELECT StudentID,
       Exam_Score,
       RANK() OVER(ORDER BY Exam_Score DESC) AS Student_Rank
FROM student_performance;

-- 14. Rank Students
SELECT StudentID,
       Exam_Score,
       RANK() OVER(ORDER BY Exam_Score DESC) AS Student_Rank
FROM student_performance;

-- 15. School Performance Dashboard Query 
SELECT
    Teacher_Quality,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Exam_Score),2) AS Average_Score,
    MAX(Exam_Score) AS Highest_Score,
    MIN(Exam_Score) AS Lowest_Score,
    ROUND(AVG(Attendance),2) AS Average_Attendance
FROM student_performance
GROUP BY Teacher_Quality
ORDER BY Average_Score DESC;

-- Find students who scored above the overall average.
SELECT StudentID,
       Exam_Score
FROM student_performance
WHERE Exam_Score >
(
    SELECT AVG(Exam_Score)
    FROM student_performance
);

