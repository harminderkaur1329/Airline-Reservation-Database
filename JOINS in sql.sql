-- 📖 SQL JOIN Operations--
-- Q15. Display each passenger along with the flight they have booked.
SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    t.ticket_id,
    f.flight_id,
    f.departure_time,
    f.arrival_time
FROM Passengers p
JOIN Tickets t
ON p.passenger_id = t.passenger_id
JOIN Flights f
ON t.flight_id = f.flight_id;
-- Q16. Display every flight along with its airline name.
SELECT
    f.flight_id,
    a.airline_name,
    f.departure_time,
    f.arrival_time,
    f.ticket_price
FROM Flights f
JOIN Airlines a
ON f.airline_id = a.airline_id;
-- Q17. Display the source airport and destination airport for every flight.
SELECT
    f.flight_id,
    src.airport_name AS Source_Airport,
    dest.airport_name AS Destination_Airport,
    f.departure_time,
    f.arrival_time
FROM Flights f
JOIN Airports src
ON f.source_airport = src.airport_id
JOIN Airports dest
ON f.destination_airport = dest.airport_id;
-- Q18. Retrieve each passenger's payment details.
SELECT
    p.first_name,
    p.last_name,
    pay.payment_method,
    pay.payment_amount,
    pay.payment_date
FROM Passengers p
JOIN Tickets t
ON p.passenger_id = t.passenger_id
JOIN Payments pay
ON t.ticket_id = pay.ticket_id;
-- Q19. Display complete ticket information including passenger name, airline, seat number, and booking status.
SELECT
    p.first_name,
    p.last_name,
    a.airline_name,
    t.seat_number,
    t.booking_status,
    f.departure_time,
    f.arrival_time
FROM Tickets t
JOIN Passengers p
ON t.passenger_id = p.passenger_id
JOIN Flights f
ON t.flight_id = f.flight_id
JOIN Airlines a
ON f.airline_id = a.airline_id;
-- Q20. List all passengers travelling with Finnair.
SELECT
    p.first_name,
    p.last_name,
    a.airline_name
FROM Passengers p
JOIN Tickets t
ON p.passenger_id = t.passenger_id
JOIN Flights f
ON t.flight_id = f.flight_id
JOIN Airlines a
ON f.airline_id = a.airline_id
WHERE a.airline_name = 'Finnair';
-- Q21. Display each booking along with the airline and payment method used.
SELECT
    t.ticket_id,
    a.airline_name,
    pay.payment_method,
    pay.payment_amount,
    t.booking_status
FROM Tickets t
JOIN Flights f
ON t.flight_id = f.flight_id
JOIN Airlines a
ON f.airline_id = a.airline_id
JOIN Payments pay
ON t.ticket_id = pay.ticket_id;
-- Q22. Retrieve all flights departing from Delhi Airport along with airline information.
SELECT
    a.airline_name,
    src.airport_name AS Source_Airport,
    dest.airport_name AS Destination_Airport,
    f.departure_time,
    f.arrival_time,
    f.ticket_price
FROM Flights f
JOIN Airlines a
ON f.airline_id = a.airline_id
JOIN Airports src
ON f.source_airport = src.airport_id
JOIN Airports dest
ON f.destination_airport = dest.airport_id
WHERE src.city = 'Delhi';