SELECT* FROM Airlines;
SELECT* FROM Airports;
SELECT* FROM Flights ;
SELECT* FROM Passengers ;
SELECT* FROM Tickets ;
SELECT* FROM PAYMENTS;
-- ✈️ Airline Reservation Database – SQL Business Questions--
-- 📖 Basic Data Retrieval--
-- Q1. Retrieve the details of all airlines.
SELECT* FROM Airlines;
-- Q2. Display the list of all airports with their city and country.
SELECT 
      airport_name, 
	  city, 
	  country,
	  airport_code 
FROM airports;
-- Q3. Retrieve all passenger records.
SELECT* FROM Passengers ;
-- Q4. Display all available flights along with their departure and arrival times.
SELECT
    flight_id,
    airline_id,
    source_airport,
    destination_airport,
    departure_time,
    arrival_time,
    total_seats,
    ticket_price
FROM Flights;
-- Q5. Retrieve all confirmed ticket bookings.
SELECT *
FROM Tickets
WHERE booking_status = 'Confirmed';
-- Q6. List all passengers belonging to India.
SELECT
    passenger_id,
    first_name,
    last_name,
    nationality,
    passport_number
FROM Passengers
WHERE nationality = 'Indian';
-- Q7. Display all payments made using the UPI payment method.
SELECT
    payment_id,
    ticket_id,
    payment_amount,
    payment_date
FROM Payments
WHERE payment_method = 'UPI';
-- Q8. Show all flights where the ticket price is greater than $500.
SELECT
    flight_id,
    airline_id,
    source_airport,
    destination_airport,
    ticket_price
FROM Flights
WHERE ticket_price > 500;