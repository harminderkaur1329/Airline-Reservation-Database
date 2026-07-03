CREATE TABLE Airlines (
    airline_id SERIAL PRIMARY KEY,
    airline_name VARCHAR(50),
    airline_code VARCHAR(10),
    country VARCHAR(50)
);
CREATE TABLE Airports (
    airport_id SERIAL PRIMARY KEY,
    airport_name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50),
    airport_code VARCHAR(10)
);
CREATE TABLE Flights (
    flight_id SERIAL PRIMARY KEY,
    airline_id INT REFERENCES Airlines(airline_id),
    source_airport INT REFERENCES Airports(airport_id),
    destination_airport INT REFERENCES Airports(airport_id),
    departure_time TIMESTAMP,
    arrival_time TIMESTAMP,
    total_seats INT,
    ticket_price DECIMAL(10,2)
);
CREATE TABLE Passengers (
    passenger_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    nationality VARCHAR(50),
    passport_number VARCHAR(20)
);
CREATE TABLE Tickets (
    ticket_id SERIAL PRIMARY KEY,
    passenger_id INT REFERENCES Passengers(passenger_id),
    flight_id INT REFERENCES Flights(flight_id),
    seat_number VARCHAR(10),
    booking_date DATE,
    booking_status VARCHAR(20)
);
CREATE TABLE Payments (
    payment_id SERIAL PRIMARY KEY,
    ticket_id INT REFERENCES Tickets(ticket_id),
    payment_method VARCHAR(30),
    payment_amount DECIMAL(10,2),
    payment_date DATE
);