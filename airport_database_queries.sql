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

SELECT -- task 6
    passenger_id,
    booking_id,
    ROW_NUMBER() OVER (
        PARTITION BY passenger_id
        ORDER BY booking_id
    ) AS booking_no
FROM bookings;

SELECT -- task 7
    flight_id,
    booking_id,
    ticket_price,
    RANK() OVER (
        PARTITION BY flight_id
        ORDER BY ticket_price DESC
    ) AS price_rank
FROM bookings;

SELECT -- task 8
    airport,
    gate,
    flight_id,
    scheduled_departure,
    LEAD(scheduled_departure) OVER (
        PARTITION BY airport, gate
        ORDER BY scheduled_departure
    ) AS next_departure
FROM flights;

SELECT -- task 9
    airline,
    flight_id,
    scheduled_departure,
    LAG(scheduled_departure) OVER (
        PARTITION BY airline
        ORDER BY scheduled_departure
    ) AS previous_departure
FROM flights;

SELECT -- task 10
    airline,
    COUNT(*) AS flight_count,
    RANK() OVER (
        ORDER BY COUNT(*) DESC
    ) AS airline_rank
FROM flights
GROUP BY airline;














	
	
	
	




	
	