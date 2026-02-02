SELECT * FROM booking; -- 1.0 task
SELECT
	booking_platform,
	COUNT(booking_id) AS count, 
	AVG(price) AS avg_price
FROM booking
GROUP BY booking_platform;

SELECT * FROM flights; -- 2.0 task
SELECT 
	airport.airport_name,
	COUNT(scheduled_arrival)
FROM flights
	LEFT JOIN airport ON flights.arrival_airport_id = airport.airport_id
GROUP BY 1;

SELECT 
	COUNT(booking_id) AS total_amount, -- 3.1 task
	SUM(price) AS total_revenue,
	MIN(price) min_price,
	MAX(price) max_price,
	ROUND(AVG(price), 2) avg_price,
	(MAX(price) - MIN(price)) price_range
FROM booking;

SELECT * FROM booking; -- 3.2 task
SELECT
	booking_platform,
	COUNT(booking_id),
	ROUND(AVG(price), 2)
FROM booking
GROUP BY booking_platform
HAVING 
	COUNT(booking_id) >= 2 AND 
	AVG(price) > (SELECT AVG(price) FROM booking);
	
SELECT -- task 4.0
	airline_name,
	ROUND(AVG(booking.price), 2) avg_price
FROM airline
	LEFT JOIN flights USING (airline_id)
	LEFT JOIN booking_flight bf USING (flight_id)
	LEFT JOIN booking ON bf.booking_id = booking.booking_id
GROUP BY airline_name
HAVING AVG(booking.price) > (SELECT AVG(price) FROM booking)
ORDER BY 2 DESC;

SELECT -- task 5.0
	flight_id,
	COUNT(booking_id) as total_count,
	SUM(b.price) as total_revenue
FROM booking_flight bf
	LEFT JOIN booking b USING (booking_id)
	LEFT JOIN flights f USING (flight_id)
	LEFT JOIN airport a ON f.departure_airport_id = a.airport_id
GROUP BY flight_id
--HAVING COUNT(booking_id) >= 5; but in this case there is no such reсord;
ORDER BY 3 DESC
LIMIT 10;

SELECT -- 6 task
    p.first_name || ' ' || p.last_name full_name,
    b.booking_id,
    ROW_NUMBER() OVER(
        partition by passenger_id 
        ORDER BY b.booking_id
        ) as booking_no
FROM passengers p 
    INNER JOIN booking b USING(passenger_id);

SELECT -- 7 task
    f.flight_id,
    b.booking_id,
    b.price,
    RANK() OVER(
        PARTITION BY f.flight_id 
        ORDER BY b.price
        )
FROM flights f 
    INNER JOIN booking_flight bf USING(flight_id)
    INNER JOIN booking b USING(booking_id)

SELECT -- 8 task
    a.airport_id,
    f.departing_gate,
    f.scheduled_departure,
    LEAD(f.scheduled_departure,1) OVER(
        PARTITION BY a.airport_id, f.departing_gate
        ORDER BY f.scheduled_departure
        ) as next_departure
FROM airport a 
    INNER JOIN flights f ON f.departure_airport_id=a.airport_id;

SELECT --9 task
    airline_id,
    flight_id,
    scheduled_departure,
    LAG(scheduled_departure) OVER (
        PARTITION BY airline_id
        ORDER BY scheduled_departure
    ) AS previous_departure
FROM flights;

SELECT -- 10 task
    airline_id, 
    flight_count,
    DENSE_RANK() OVER(
        ORDER BY flight_count
        )
FROM (
    SELECT airline_id,
    COUNT(flight_id) flight_count
    FROM flights
    GROUP BY airline_id
    );














	
	
	
	




	

	
