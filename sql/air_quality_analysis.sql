USE air_quality_db;
SHOW TABLES;
SELECT *
FROM city_day
LIMIT 10;
SELECT COUNT(*) AS total_records
FROM city_day;
SELECT COUNT(DISTINCT City) AS total_cities
FROM city_day;
SELECT City,
       ROUND(AVG(AQI),2) AS Average_AQI
FROM city_day
GROUP BY City
ORDER BY Average_AQI DESC;
SELECT City,
       ROUND(AVG(AQI),2) AS Average_AQI
FROM city_day
GROUP BY City
ORDER BY Average_AQI DESC
LIMIT 10;
SELECT City,
       ROUND(AVG(AQI),2) AS Average_AQI
FROM city_day
GROUP BY City
ORDER BY Average_AQI ASC
LIMIT 10;
SELECT City,
       Date,
       AQI
FROM city_day
ORDER BY AQI DESC
LIMIT 10;
SELECT City,
       ROUND(AVG(`PM2.5`),2) AS Avg_PM25
FROM city_day
GROUP BY City
ORDER BY Avg_PM25 DESC;
SELECT City,
       ROUND(AVG(PM10),2) AS Avg_PM10
FROM city_day
GROUP BY City
ORDER BY Avg_PM10 DESC;
SELECT AQI_Bucket,
       COUNT(*) AS Total_Days
FROM city_day
GROUP BY AQI_Bucket;



