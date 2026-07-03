-- 📖 Advanced SQL Queries--
-- Q28. Rank airlines based on the total revenue generated using the RANK() function.
SELECT
    a.airline_name,
    SUM(pay.payment_amount) AS total_revenue,
    RANK() OVER (ORDER BY SUM(pay.payment_amount) DESC) AS revenue_rank
FROM Airlines a
JOIN Flights f
    ON a.airline_id = f.airline_id
JOIN Tickets t
    ON f.flight_id = t.flight_id
JOIN Payments pay
    ON t.ticket_id = pay.ticket_id
GROUP BY a.airline_name;
-- Q29. Identify the Top 3 airlines with the highest ticket sales.
SELECT
    a.airline_name,
    COUNT(t.ticket_id) AS tickets_sold
FROM Airlines a
JOIN Flights f
    ON a.airline_id = f.airline_id
JOIN Tickets t
    ON f.flight_id = t.flight_id
GROUP BY a.airline_name
ORDER BY tickets_sold DESC
LIMIT 3;
-- Q30. Find passengers who have booked more than one flight.
SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    COUNT(t.flight_id) AS total_flights
FROM Passengers p
JOIN Tickets t
    ON p.passenger_id = t.passenger_id
GROUP BY
    p.passenger_id,
    p.first_name,
    p.last_name
HAVING COUNT(t.flight_id) > 1
ORDER BY total_flights DESC;