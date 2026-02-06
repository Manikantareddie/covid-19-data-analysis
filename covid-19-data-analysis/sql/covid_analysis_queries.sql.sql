DROP DATABASE IF EXISTS covid_analysis;
CREATE DATABASE covid_analysis;
USE covid_analysis;

CREATE TABLE covid_global (
    country VARCHAR(100),
    confirmed INT,
    deaths INT,
    recovered INT,
    active INT,
    new_cases INT,
    new_deaths INT,
    new_recovered INT,
    death_rate_per_100_cases FLOAT,
    recovery_rate_per_100_cases FLOAT,
    confirmed_last_week INT,
    one_week_change INT,
    one_week_percent_increase FLOAT,
    who_region VARCHAR(50),
    growth_category VARCHAR(20)
);

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/covid_global_cleaned.csv'
INTO TABLE covid_global
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM covid_global LIMIT 5;

SELECT 
    COUNT(*) AS total_countries,
    SUM(confirmed) AS total_confirmed_cases,
    SUM(deaths) AS total_deaths,
    SUM(recovered) AS total_recovered
FROM covid_global;

SELECT 
    country,
    confirmed,
    deaths,
    active
FROM covid_global
ORDER BY confirmed DESC
LIMIT 10;

SELECT 
    country,
    confirmed,
    deaths,
    death_rate_per_100_cases
FROM covid_global
WHERE confirmed > 10000
ORDER BY death_rate_per_100_cases DESC
LIMIT 10;

SELECT 
    who_region,
    SUM(confirmed) AS total_cases,
    SUM(deaths) AS total_deaths,
    ROUND(AVG(death_rate_per_100_cases), 2) AS avg_death_rate
FROM covid_global
GROUP BY who_region
ORDER BY total_cases DESC;

SELECT 
    country,
    one_week_percent_increase,
    growth_category
FROM covid_global
ORDER BY one_week_percent_increase DESC
LIMIT 10;







