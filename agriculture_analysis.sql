create database agri;

use agri;

select * from agriculture_dataset;

select Crop_Type,count(Yield) from agriculture_dataset group by Crop_Type;

select Irrigation_Type,count(Yield) from agriculture_dataset group by Irrigation_Type;

select count(Farm_ID) from agriculture_dataset;

-- avg yield by crop
select Crop_Type,avg(Yield)  as avg_yield_tons from agriculture_dataset group by Crop_Type order by avg_yield_tons desc;

-- highest yield
select Crop_Type,avg(Yield)  as avg_yield_tons from agriculture_dataset group by Crop_Type order by avg_yield_tons desc limit 1;

-- lowest yield
select Crop_Type,avg(Yield)  as avg_yield_tons from agriculture_dataset group by Crop_Type order by avg_yield_tons asc limit 1;

-- avg yield by irrigation
select Irrigation_Type,avg(Yield) as avg_irrigation_yield from agriculture_dataset group by Irrigation_Type order by avg_irrigation_yield desc;

-- Most water-efficient irrigation method
SELECT
    Irrigation_Type,
    AVG(Yield/Water_Usage) AS yield_per_water
FROM agriculture_dataset
WHERE Water_Usage > 0
GROUP BY Irrigation_Type
ORDER BY yield_per_water DESC;

select * from agriculture_dataset;

-- Does increasing fertilizer always increase yield?
SELECT
    CASE
        WHEN Fertilizer_Used < 2 THEN 'Low Fertilizer'
        WHEN Fertilizer_Used BETWEEN 2 AND 4 THEN 'Medium Fertilizer'
        ELSE 'High Fertilizer'
    END AS fertilizer_level,
    AVG(Yield) AS avg_yield
FROM agriculture_dataset
GROUP BY fertilizer_level
ORDER BY avg_yield DESC;

-- Yield per ton of fertilizer by crop
SELECT
    Crop_Type,
    AVG(Yield / Fertilizer_Used) AS yield_per_ton_fertilizer
FROM agriculture_dataset
WHERE Fertilizer_Used > 0
GROUP BY Crop_Type
ORDER BY yield_per_ton_fertilizer DESC;

select * from agriculture_dataset;

-- Yield per kg of pesticide by crop
SELECT
    Crop_Type,
    AVG(Yield / Pesticide_Used) AS yield_per_ton_Pesticide
FROM agriculture_dataset
WHERE Pesticide_Used > 0
GROUP BY Crop_Type
ORDER BY yield_per_ton_Pesticide DESC;

-- Average yield by soil type
select Soil_Type, avg(Yield) as avg_yield_soil
from agriculture_dataset
group by Soil_Type order by avg_yield_soil desc;

select * from agriculture_dataset;

-- Best season for each crop
select Season, avg(Yield) as avg_yield_season
from agriculture_dataset
group by Season order by avg_yield_season desc;

-- Farms with high resource usage but low yield
SELECT*FROM agriculture_dataset
WHERE Water_Usage> (
        SELECT AVG(Water_Usage) FROM agriculture_dataset
    )
  AND Fertilizer_Used > (
        SELECT AVG(Fertilizer_Used) FROM agriculture_dataset
    )
  AND Yield< (
        SELECT AVG(Yield) FROM agriculture_dataset
    );
