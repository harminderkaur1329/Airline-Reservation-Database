# Airline Reservation Database Schema

## Airlines

| Column | Data Type | Key | Description |
|---------|----------|-----|-------------|
| airline_id | SERIAL | Primary Key | Unique identifier for each airline |
| airline_name | VARCHAR(50) | | Airline name |
| airline_code | VARCHAR(10) | | Airline code |
| country | VARCHAR(50) | | Country where the airline is based |

---

## Airports

| Column | Data Type | Key | Description |
|---------|----------|-----|-------------|
| airport_id | SERIAL | Primary Key | Unique airport identifier |
| airport_name | VARCHAR(100) | | Airport name |
| city | VARCHAR(50) | | Airport city |
| country | VARCHAR(50) | | Airport country |
| airport_code | VARCHAR(10) | | IATA airport code |

---

## Flights

| Column | Data Type | Key | Description |
|---------|----------|-----|-------------|
| flight_id | SERIAL | Primary Key | Unique flight identifier |
| airline_id | INT | Foreign Key | References Airlines |
| source_airport | INT | Foreign Key | Departure airport |
| destination_airport | INT | Foreign Key | Arrival airport |
| departure_time | TIMESTAMP | | Flight departure time |
| arrival_time | TIMESTAMP | | Flight arrival time |
| total_seats | INT | | Total seats available |
| ticket_price | DECIMAL(10,2) | | Price per ticket |

---

## Passengers

| Column | Data Type | Key | Description |
|---------|----------|-----|-------------|
| passenger_id | SERIAL | Primary Key | Unique passenger identifier |
| first_name | VARCHAR(50) | | Passenger first name |
| last_name | VARCHAR(50) | | Passenger last name |
| gender | VARCHAR(10) | | Gender |
| nationality | VARCHAR(50) | | Passenger nationality |
| passport_number | VARCHAR(20) | | Passport number |

---

## Tickets

| Column | Data Type | Key | Description |
|---------|----------|-----|-------------|
| ticket_id | SERIAL | Primary Key | Unique ticket identifier |
| passenger_id | INT | Foreign Key | References Passengers |
| flight_id | INT | Foreign Key | References Flights |
| seat_number | VARCHAR(10) | | Assigned seat |
| booking_date | DATE | | Booking date |
| booking_status | VARCHAR(20) | | Confirmed, Pending or Cancelled |

---

## Payments

| Column | Data Type | Key | Description |
|---------|----------|-----|-------------|
| payment_id | SERIAL | Primary Key | Unique payment identifier |
| ticket_id | INT | Foreign Key | References Tickets |
| payment_method | VARCHAR(30) | | Payment method |
| payment_amount | DECIMAL(10,2) | | Amount paid |
| payment_date | DATE | | Payment date |
