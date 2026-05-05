-- EXPLORATORY DATA ANALYSIS OF CLEANED AUTO_MPG

-- FIRST STEP
-- Checking the basic overview of the dataset
-- by doing this, you understand the structure and ranges of the dataset.
-- also it makes us understand the fuel efficiency and engine power. 

SELECT 
    COUNT(*) AS total_records,
    MIN(mpg) AS min_mpg,
    MAX(mpg) AS max_mpg,
    AVG(mpg) AS avg_mpg,
    MIN(horsepower_clean) AS min_hp,
    MAX(horsepower_clean) AS max_hp,
    AVG(horsepower_clean) AS avg_hp
FROM autompg_staging
;

-- SECOND STEP
-- This step looks at the mpg distribution (fuel efficiency)
-- this shows how fuel efficient cars are distributed.

SELECT 
    CASE 
        WHEN mpg < 15 THEN 'Low MPG'
        WHEN mpg BETWEEN 15 AND 25 THEN 'Medium MPG'
        ELSE 'High MPG'
    END AS mpg_category,
    COUNT(*) AS count
FROM autompg_staging
GROUP BY mpg_category
;

-- THIRD STEP
-- Cylinder vs Fuel efficiency (MPG)
-- fewer cylinders usually have higher mpg or efficiency
-- while much cylinder usually have more power but less mpg or efficiency

SELECT 
cylinders,
    AVG(mpg) AS avg_mpg,
    COUNT(*) AS total_cars
FROM autompg_staging
GROUP BY cylinders
ORDER BY cylinders
;

-- FOURTH STEP
-- this is to check the car weight and mpg relationship

SELECT 
    weight,
    mpg
FROM autompg_staging
ORDER BY weight
;
-- if you run the above code, you will notice heavier cars have
-- lower mpg but for clearer analysis. see below

SELECT 
    ROUND(weight, -2) AS weight_group,
    AVG(mpg) AS avg_mpg
FROM autompg_staging
GROUP BY weight_group
ORDER BY weight_group
;

-- FIFTH STEP
-- this step looks at the horsepower and mpg relationship
-- from the running of this code, you will see that higher 
-- horsepower reduces the fuel efficiency.

SELECT 
    ROUND(horsepower_clean, -1) AS hp_group,
    AVG(mpg) AS avg_mpg
FROM autompg_staging
GROUP BY hp_group
ORDER BY hp_group DESC
;

-- SIXTH STEP
-- This step looks at the origin analysis
-- thus comparing fuel efficiency across regions (e.g., US vs Europe vs Japan).

SELECT 
    origin,
    COUNT(*) AS total_cars,
    AVG(mpg) AS avg_mpg,
    AVG(horsepower_clean) AS avg_hp
FROM autompg_staging
GROUP BY origin
;

-- SEVENTH STEP
-- This step checks for the trend over time and 
-- what was noticed is that mpg increases over time and 
-- also improves car technology. 

SELECT 
    model_year,
    AVG(mpg) AS avg_mpg,
    AVG(horsepower_clean) AS avg_hp
FROM autompg_staging
GROUP BY model_year
ORDER BY model_year
;

-- EIGHT STEP
-- This steps checks the acceleration analysis and 
-- it explores the trade off between speed and efficiency. 

SELECT 
    ROUND(acceleration, 1) AS accel_group,
    AVG(mpg) AS avg_mpg
FROM autompg_staging
GROUP BY accel_group
ORDER BY accel_group
;

-- NINTH STEP
-- This steps checks the top and bottom performance
-- for most fuel-efficient cars

SELECT `car name`, mpg
FROM autompg_staging
ORDER BY mpg DESC
LIMIT 10
;

-- for least fuel-efficient cars
SELECT `car name`, mpg
FROM autompg_staging
ORDER BY mpg ASC
LIMIT 10
;

-- LAST STEP
-- This checks the Correlation-style Insight
-- which shows (Key Relationships)

SELECT 
    AVG(mpg) AS avg_mpg,
    AVG(weight) AS avg_weight,
    AVG(horsepower_clean) AS avg_hp,
    AVG(displacement) AS avg_displacement
FROM autompg_staging
;
-- MPG decreases when weight, horsepower, and displacement increases
-- In simple terms: MPG (Miles Per Gallon) = how fuel-efficient a car is
-- When MPG goes down, the car is using more fuel
-- So Cars become less fuel-efficient as they get heavier, more powerful, and have bigger engines.