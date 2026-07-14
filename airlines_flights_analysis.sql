SELECT * FROM flights.flights;

ALTER TABLE flights
DROP COLUMN departure,
DROP COLUMN arrival;

ALTER TABLE flights
DROP COLUMN duration_mints;

SELECT airline, COUNT(*)AS total_flights, MONTHNAME(date_of_journey) AS month FROM flights
GROUP BY MONTHNAME(date_of_journey), airline
ORDER BY COUNT(*) DESC
LIMIT 1;

SELECT MAX(price),ROUND(AVG(price)) AS avg_price ,DAYNAME(date_of_journey) AS dayname FROM flights
GROUP BY DAYNAME(date_of_journey)
ORDER BY MAX(price) DESC;

SELECT airline, COUNT(*)AS total_flights, MONTHNAME(date_of_journey) AS month FROM flights
WHERE airline = "indigo"
GROUP BY MONTHNAME(date_of_journey), airline
ORDER BY month;

SELECT * FROM flights;

SELECT * FROM flights
WHERE dep_time BETWEEN "10:00" AND "14:00" AND Source = "banglore" AND Destination = "delhi";


SELECT COUNT(*), DAYNAME(date_of_journey) AS day_name
FROM flights
WHERE source = "banglore" and DAYNAME(date_of_journey) = "saturday" OR DAYNAME(date_of_journey) ="sunday"
GROUP BY day_name;

SELECT duration, REPLACE(TRIM(SUBSTRING_INDEX(duration," ",1)),"h","")*60 , REPLACE(TRIM(SUBSTRING_INDEX(duration," ",-1)),"m","") AS "total_time(in minutes)" FROM flights;

ALTER TABLE flights
ADD COLUMN minutes INT;

UPDATE flights
SET minutes = (REPLACE(TRIM(SUBSTRING_INDEX(duration," ",1)),"h","")*60 + REPLACE(TRIM(SUBSTRING_INDEX(duration," ",-1)),"m",""));

SET sql_safe_updates = 0;

ALTER TABLE flights
MODIFY COLUMN minutes double;

ALTER TABLE FLIGHTS
ADD COLUMN departure DATETIME;

SELECT * FROM flights;

SELECT TIME_FORMAT(dep_time,"%H:%i:%S") FROM flights;

UPDATE flights
SET dep_time = TIME_FORMAT(dep_time,"%H:%i:%S");

SELECT CONCAT(date_of_journey," ",dep_time) FROM flights;

UPDATE flights
SET departure = CONCAT(date_of_journey," ",dep_time);

DESCRIBE flights;

SELECT * FROM flights;

SELECT  REPLACE(TRIM(SUBSTRING_INDEX(duration," ",1)),"h","")*60 +
		CASE
        WHEN SUBSTRING_INDEX(duration," ",-1) = SUBSTRING_INDEX(duration," ",1) THEN 0
        ELSE REPLACE(TRIM(SUBSTRING_INDEX(duration," ",-1)),"m","")
        END
FROM flights;

ALTER TABLE flights
MODIFY COLUMN minutes INT;


DESCRIBE flights;

UPDATE flights
SET minutes = CAST(REPLACE(LOWER(TRIM(SUBSTRING_INDEX(duration," ",1))),"h","")AS UNSIGNED)*60 +
		CASE
        WHEN SUBSTRING_INDEX(duration," ",-1) = SUBSTRING_INDEX(duration," ",1) THEN 0
        ELSE CAST(REPLACE(LOWER(TRIM(SUBSTRING_INDEX(duration," ",-1))),"m","")AS UNSIGNED)
        END
WHERE `index` BETWEEN 901 AND 1000;

SELECT DISTINCT duration
FROM flights
ORDER BY duration;

SELECT CAST(REPLACE(LOWER(TRIM(SUBSTRING_INDEX(duration," ",1))),"h","")AS UNSIGNED)*60 +
		CASE
        WHEN SUBSTRING_INDEX(duration," ",-1) = SUBSTRING_INDEX(duration," ",1) THEN 0
        ELSE CAST(REPLACE(LOWER(TRIM(SUBSTRING_INDEX(duration," ",-1))),"m","")AS UNSIGNED)
        END
FROM flights;

SELECT DATE_ADD(departure, INTERVAL minutes MINUTE)
FROM flights;

ALTER TABLE flights
ADD COLUMN arrival datetime;

UPDATE flights
SET arrival = DATE_ADD(departure, INTERVAL minutes MINUTE);

SELECT DATE_ADD(TIME(departure), INTERVAL TIME(arrival) HOUR) FROM flights;

SELECT * FROM flights;




