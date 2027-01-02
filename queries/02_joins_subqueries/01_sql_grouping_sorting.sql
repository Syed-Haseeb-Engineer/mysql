SHOW TABLES;

-- 1.find top 5 samsung phones with biggest screen size
SELECT model,screen_size  FROM smartphones WHERE brand_name ='samsung'ORDER BY screen_size  DESC LIMIT 5;

-- 2.sort all the phone with in decending order of number of total cameras
SELECT model,num_front_cameras + num_rear_cameras AS "total_cameras" FROM smartphones ORDER BY total_cameras DESC;

-- 3.sort data on the basis of ppi in decreasing order
SElECT ROUND(SQRT(resolution_width * resolution_width + resolution_height *resolution_height )) AS 'ppi' FROM smartphones ORDER BY ppi DESC;

-- 4.find the phone with 2nd largest battery
SELECT model,battery_capacity  FROM smartphones ORDER BY battery_capacity DESC LIMIT 1,1;

-- 5.find the name and rating of the worst ratted apple phone
SELECT model,rating FROM smartphones WHERE brand_name = 'apple' ORDER BY rating ASC LIMIT 1;

-- 6.sort phones alphabetically and then on the basis of rating in desc order
SElECT * FROM smartphones ORDER BY brand_name ASC, rating DESC;

-- 7.sort phones alphabetically and then on the basis of pric in asc order
SELECT * FROM smartphones ORDER BY brand_name ASC, price ASC;


-- **********************************************************************************************************

-- Grouping Data
-- 1.Group smartphones by brand and get the count, average price, max rating, avg screen size and avg battery capacity 
SELECT  brand_name,count(*) AS 'num_of_smartphones', ROUND(AVG(price)) AS 'avg_price',ROUND(Max(rating)) AS 'max_rating',ROUND(AVG(screen_size)) AS 'avg_screen_size',ROUND(AVG(battery_capacity)) AS 'avg_battery_capacity' FROM smartphones GROUP BY brand_name;

-- Group by animation on infytq.com

-- 2.Group smartphones by wheather they have an NFC and get the average price and rating
SELECT  has_nfc,ROUND(AVG(price)) AS 'avg_price', ROUND(AVG(rating)) AS 'avg_rating' FROM smartphones GROUP BY has_nfc;

-- 3.Group smartphones by the extended memory available and get the average price
SElECT extended_memory_available, ROUND(AVG(price)) AS 'avg_price' FROM smartphones  GROUP BY extended_memory_available;

-- 4.Group smartphones by the brand and processor brand and get the count of models and the average primary camera resolution(rear)
SELECT brand_name, processor_brand ,count(*) AS 'no_of_models', ROUND(AVG(primary_camera_rear)) AS 'average_primary_camera' FROM smartphones GROUP BY brand_name,processor_brand; 

-- 5.find top 5 most costly phone brands
SELECT brand_name,ROUND(AVG(price)) AS 'avg_price' FROM smartphones GROUP BY brand_name ORDER BY avg_price DESC LIMIT 5;

-- 6.which brand makes the smallest screen smartphones 
SELECT brand_name, ROUND(AVG(screen_size)) AS 'avg_screen_size' FROM smartphones GROUP BY brand_name ORDER BY avg_screen_size ASC LIMIT 1;

-- 7.avg price of 5g phones vs avg price of non 5g phones
SELECT has_5g, COUNT(*) AS 'phone_count', ROUND(AVG(price),2) AS 'avg_price' FROM smartphones GROUP BY has_5g ORDER BY has_5g DESC; 

-- 8.Group smartphones by the brand, and find the brand with the highest number of models that have both NFC and an IR blaster
SELECT brand_name,count(*) AS 'no_of_brand' FROM smartphones WHERE has_ir_blaster='True' AND has_nfc='True' GROUP BY brand_name ORDER BY no_of_brand DESC LIMIT 1;  

-- 9.find all samsung 5g enabled smartphones and find out the avg price for NFC and Non-NFC phones
SELECT has_nfc, ROUND(AVG(price)) AS 'avg_price' FROM smartphones WHERE brand_name = 'samsung' AND has_5g = 'True' GROUP BY has_nfc;

-- 10.find the phone name,price of the costliest phone
SELECT model,price FROM smartphones ORDER BY price DESC LIMIT 1;

-- below is complex which is waste of time
-- SELECT model,MAX(price) AS 'highest_price' FROM smartphones GROUP BY model ORDER BY highest_price DESC LIMIT 1;

-- **********************************************************************************************************


-- Having clause
-- having clause works on group by as same how we use where clause for normal query

SELECT brand_name,count(*) AS 'count', ROUND(AVG(price)) AS 'avg_price' FROM smartphones GROUP BY brand_name HAVING count>=40 ORDER BY avg_price DESC ;

-- 1.find the avg rating of smartphone brands which have more than 20 phones
SELECT brand_name,count(*) AS 'count', ROUND(AVG(rating)) AS 'avg_rating' FROM smartphones GROUP BY brand_name HAVING count>=40 ORDER BY avg_rating DESC ;

-- 2.find the top 3 brands with the highest avg ram that have a refresh rate of at least 90 Hz and fast charging available and dont consider brands which have less that 10 phones
SELECT brand_name,ROUND(AVG(ram_capacity)) AS 'avg_ram' FROM smartphones WHERE refresh_rate >90 AND fast_charging_available = 1 GROUP BY brand_name HAVING COUNT(*)>10 ORDER BY 'avg_ram' DESC LIMIT 3;

-- 3.find the avg price of all the brands with avg rating > 70 and num_phones more than 10 among all 5g enabled phones
SELECT brand_name, ROUND(AVG(price)) AS 'avg_price' FROM smartphones WHERE has_5g = 'True' GROUP BY brand_name HAVING AVG(rating)>70 AND COUNT(*)>10;

-- **********************************************************************************************************

-- practice
-- 1.find the top 5 batsman in IPL
SElECT batter, SUM(batsman_run) AS 'runs' FROM IPL_Ball_by_Ball GROUP BY batter ORDER BY runs DESC LIMIT 5;

-- 2.find the 2nd highest 6 hitter in IPL
SELECT batter, COUNT(*) AS 'num_sixes' FROM IPL_Ball_by_Ball WHERE batsman_run = 6  GROUP BY batter ORDER BY num_sixes DESC LIMIT 1,1;

-- 3.find virat kohli's performance against all ipl teams
SELECT batter FROM IPL_Ball_by_Ball WHERE batter = 'V Kohli';

-- 4.find top 10 batsman with centuries in IPL
SELECT batter, ID, SUM(batsman_run) AS 'score' FROM IPL_Ball_by_Ball GROUP BY batter, ID HAVING score>=100 ORDER BY batter DESC;

-- 5. find the top 5 batsman with highest strike rate who have played a min of 1000 balls
SELECT batter,SUM(batsman_run), COUNT(batsman_run), ROUND((SUM(batsman_run)/COUNT(batsman_run))*100,2) AS 'sr' FROM IPL_Ball_by_Ball GROUP BY batter HAVING COUNT(batsman_run)>100 ORDER BY sr DESC LIMIT 5;

SELECT COUNT(*) FROM IPL_Ball_by_Ball;
