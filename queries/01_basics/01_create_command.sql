CREATE TABLE users(
	user_id INTEGER NOT NULL, 
	name VARCHAR(255)NOT NULL,
	email VARCHAR(255) NOT NULL,
	password VARCHAR(255) NOT NULL,
	
	CONSTRAINT users_email_unique UNIQUE(email)
)

DROP TABLE movies;
SHOW TABLES;

SELECT COUNT(*) AS imported_rows FROM movies;
SHOW WARNINGS;

CREATE TABLE IF NOT EXISTS `bengaluru_weather_2024_2025` (
    `time` VARCHAR(32) NOT NULL,
    `temperature_2m` DOUBLE NOT NULL,
    `relative_humidity_2m` INT NOT NULL,
    `precipitation` DOUBLE NOT NULL,
    `wind_speed_10m` DOUBLE NOT NULL,
    `city` VARCHAR(16) NOT NULL
);

CREATE TABLE IF NOT EXISTS `bengaluru_weather_hourly` (
    `time_epoch` INT NOT NULL,
    `time` VARCHAR(32) NOT NULL,
    `temp_c` DOUBLE NOT NULL,
    `temp_f` DOUBLE NOT NULL,
    `is_day` INT NOT NULL,
    `wind_mph` DOUBLE NOT NULL,
    `wind_kph` DOUBLE NOT NULL,
    `wind_degree` INT NOT NULL,
    `wind_dir` VARCHAR(16) NOT NULL,
    `pressure_mb` DOUBLE NOT NULL,
    `pressure_in` DOUBLE NOT NULL,
    `precip_mm` DOUBLE NOT NULL,
    `precip_in` DOUBLE NOT NULL,
    `snow_cm` DOUBLE NOT NULL,
    `humidity` INT NOT NULL,
    `cloud` INT NOT NULL,
    `feelslike_c` DOUBLE NOT NULL,
    `feelslike_f` DOUBLE NOT NULL,
    `windchill_c` DOUBLE NOT NULL,
    `windchill_f` DOUBLE NOT NULL,
    `heatindex_c` DOUBLE NOT NULL,
    `heatindex_f` DOUBLE NOT NULL,
    `dewpoint_c` DOUBLE NOT NULL,
    `dewpoint_f` DOUBLE NOT NULL,
    `will_it_rain` INT NOT NULL,
    `chance_of_rain` INT NOT NULL,
    `will_it_snow` INT NOT NULL,
    `chance_of_snow` INT NOT NULL,
    `vis_km` DOUBLE NOT NULL,
    `vis_miles` DOUBLE NOT NULL,
    `gust_mph` DOUBLE NOT NULL,
    `gust_kph` DOUBLE NOT NULL,
    `uv` DOUBLE NOT NULL,
    `wetbulb_c` DOUBLE NOT NULL,
    `wetbulb_f` DOUBLE NOT NULL,
    `short_rad` DOUBLE NOT NULL,
    `diff_rad` DOUBLE NOT NULL,
    `dni` DOUBLE NOT NULL,
    `gti` DOUBLE NOT NULL,
    `city` VARCHAR(16) NOT NULL,
    `country` VARCHAR(16) NOT NULL,
    `condition_text` VARCHAR(32) NOT NULL,
    `condition_icon` VARCHAR(64) NOT NULL,
    `condition_code` INT NOT NULL,
    `air_quality_co` DOUBLE NOT NULL,
    `air_quality_no2` DOUBLE NOT NULL,
    `air_quality_o3` DOUBLE NOT NULL,
    `air_quality_so2` DOUBLE NOT NULL,
    `air_quality_pm2_5` DOUBLE NOT NULL,
    `air_quality_pm10` DOUBLE NOT NULL,
    `air_quality_us_epa_index` INT NOT NULL,
    `air_quality_gb_defra_index` INT NOT NULL
);