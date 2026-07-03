-- 📖 Filtering & Sorting--
-- Q9. Display flights departing after 10 August 2026.
SELECT
    flight_id,
    airline_id,
    source_airport,
    destination_airport,
    departure_time,
    arrival_time,
    ticket_price
FROM Flights
WHERE departure_time > '2026-08-10'
ORDER BY departure_time;
-- Q10. Retrieve passengers whose last name starts with the letter 'S'.
SELECT
    passenger_id,
    first_name,
    last_name,
    nationality
FROM Passengers
WHERE last_name LIKE 'S%';
-- Q11. Display all flights travelling from Delhi to Toronto.
-- ==========================================
-- Q11. Display all flights travelling
--      from Delhi to Toronto.
-- ==========================================

SELECT
    flight_id,
    airline_id,
    departure_time,
    arrival_time,
    ticket_price
FROM Flights
WHERE source_airport = (
    SELECT airport_id
    FROM Airports
    WHERE city = 'Delhi'
)
AND destination_airport = (
    SELECT airport_id
    FROM Airports
    WHERE city = 'Toronto'
);
-- Q12. Retrieve all cancelled ticket bookings.
SELECT
    ticket_id,
    passenger_id,
    flight_id,
    seat_number,
    booking_date
FROM Tickets
WHERE booking_status = 'Cancelled';
-- Q13. Display the Top 5 most expensive flights.
SELECT
    flight_id,
    airline_id,
    source_airport,
    destination_airport,
    ticket_price
FROM Flights
ORDER BY ticket_price DESC
LIMIT 5;
-- Q14. Sort all flights by ticket price in descending order.
SELECT
    flight_id,
    airline_id,
    source_airport,
    destination_airport,
    ticket_price
FROM Flights
ORDER BY ticket_price DESC;