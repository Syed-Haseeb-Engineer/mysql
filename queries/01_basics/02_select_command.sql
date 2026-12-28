CREATE TABLE users(
	user_id INTEGER PRIMARY KEY AUTO_INCREMENT,
	name VARCHAR(255) NOT NULL,
	email VARCHAR(255) NOT NULL UNIQUE,
	password VARCHAR(255) NOT NULL 
	)

INSERT INTO campusx.users (user_id, name,email,password)
VALUES (1,'Haseeb','haseeb@gmail.com','1234')

INSERT INTO users (user_id, name,email,password)
VALUES (2,'Khalander','khalander@gmail.com','1234')

INSERT INTO users VALUES
(NULL,'Raqeeb','raqeeb@gmail.com','1234'),
(NULL,'Saqeeb','saqeeb@gmail.com','1234')

SELECT * FROM campusx.users;

SHOW DATABASES;

USE campusx;

SHOW TABLES;

DESC users;


DROP TABLE users;


SELECT * FROM smartphones;

SELECT COUNT(*) AS total_rows FROM smartphones_cleaned_v6;


CREATE TABLE IF NOT EXISTS smartphones_cleaned_v6 (
    brand_name VARCHAR(50),
    model VARCHAR(120),
    price INT,
    rating DOUBLE NULL,
    has_5g VARCHAR(10),
    has_nfc VARCHAR(10),
    has_ir_blaster VARCHAR(10),
    processor_brand VARCHAR(50) NULL,
    num_cores DOUBLE NULL,
    processor_speed DOUBLE NULL,
    battery_capacity DOUBLE NULL,
    fast_charging_available INT,
    fast_charging DOUBLE NULL,
    ram_capacity DOUBLE NULL,
    internal_memory DOUBLE NULL,
    screen_size DOUBLE NULL,
    refresh_rate INT,
    num_rear_cameras INT,
    num_front_cameras DOUBLE NULL,
    os VARCHAR(50) NULL,
    primary_camera_rear DOUBLE NULL,
    primary_camera_front DOUBLE NULL,
    extended_memory_available INT,
    extended_upto DOUBLE NULL,
    resolution_width INT,
    resolution_height INT
);

SELECT * FROM smartphones;

SELECT COUNT(*) AS total_rows FROM smartphones;

SELECT * FROM campusx.users;

SELECT OS,model,battery_capacity FROM smartphones;

SELECT OS AS 'Operating System',model,battery_capacity AS 'MAH' FROM smartphones;

SELECT model,SQRT(resolution_width+resolution_height *resolution_width+resolution_height)/screen_size AS PPI  FROM smartphones;

SELECT model,rating/10 FROM smartphones;

SELECT model, 'smartphone' AS 'type' FROM smartphones;

SELECT DISTINCT(brand_name) AS 'All Brands' FROM smartphones;
SELECT DISTINCT(processor_brand) AS 'all_processors' FROM smartphones;
SELECT DISTINCT(os) AS 'all_processors' FROM smartphones;

SELECT DISTINCT brand_name,processor_brand FROM smartphones;

SELECT * FROM smartphones WHERE brand_name='apple';
SELECT * FROM smartphones WHERE price>50000;
SELECT * FROM smartphones WHERE price>10000 AND price <20000;
-- commenting in mysql

SELECT * FROM smartphones WHERE price BETWEEN 10000 and 20000;

SELECT * FROM smartphones WHERE price < 15000 AND rating>80 AND processor_brand ="snapdragon";

SELECT * FROM smartphones WHERE brand_name = 'samsung' AND ram_capacity >8;

SELECT * FROM smartphones WHERE brand_name ='samsung' AND processor_brand ='snapdragon';

SELECT DISTINCT(brand_name) FROM smartphones WHERE price>100000;

SELECT * FROM smartphones WHERE processor_brand ='snapdragon' OR processor_brand ="exynos" OR processor_brand = 'bionic';
SELECT * FROM smartphones WHERE processor_brand  IN('snapdragon','exynos','bionic','dimensity');
SELECT * FROM smartphones WHERE processor_brand  NOT IN('snapdragon','exynos','bionic','dimensity');

SElECT * FROM smartphones WHERE processor_brand  = 'mediatek';

UPDATE smartphones SET processor_brand='dimensity' WHERE processor_brand = 'mediatek';
UPDATE users SET email='haseeb@yahoo.com',password='123456' WHERE name='Haseeb';
SELECT * FROM users u ;

SELECT * FROM smartphones s WHERE PRICE > 200000;
DELETE FROM smartphones WHERE PRICE > 200000;

SELECT * FROM smartphones s WHERE primary_camera_rear>100;
DELETE FROM smartphones WHERE primary_camera_rear >100;

DELETE FROM smartphones WHERE primary_camera_rear >150 AND brand_name ='samsung';
SELECT * FROM smartphones WHERE primary_camera_rear >150 AND brand_name ='samsung';
SELECT * FROM smartphones WHERE primary_camera_rear >150;

SELECT MAX(price) FROM smartphones;
SELECT MAX(ram_capacity) FROM smartphones;
SELECT MIN(ram_capacity) FROM smartphones;

SELECT MAX(price) FROM smartphones WHERE brand_name = 'samsung';
SELECT * FROM smartphones WHERE brand_name='samsung' AND price = 163980;

SELECT AVG(rating) FROM smartphones WHERE brand_name ='oneplus';
SELECT AVG(price) FROM smartphones WHERE brand_name ='apple';

SELECT SUM(price) FROM smartphones;

SELECT COUNT(*) FROM smartphones WHERE brand_name ='apple';

SELECT COUNT(DISTINCT(brand_name)) FROM smartphones;
SELECT COUNT(DISTINCT(processor_brand)) FROM smartphones;

SELECT STD(screen_size) FROM smartphones;
SELECT VARIANCE(screen_size) FROM smartphones;

SELECT ABS(price - 100000) AS 'temp' FROM smartphones;

SELECT model,ROUND(SQRT(resolution_width+resolution_height *resolution_width+resolution_height)/screen_size,2) AS PPI  FROM smartphones;

SELECT CEIL(screen_size) FROM smartphones;
SELECT FLOOR(screen_size) FROM smartphones;
TRUNCATE TABLE smartphones;
ROLLBACK;


SELECT CURRENT_USER(), USER();