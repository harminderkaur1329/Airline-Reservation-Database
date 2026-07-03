INSERT INTO Airlines (airline_name, airline_code, country)
VALUES
('Air India', 'AI', 'India'),
('Finnair', 'AY', 'Finland'),
('Qatar Airways', 'QR', 'Qatar'),
('Air Canada', 'AC', 'Canada'),
('Lufthansa', 'LH', 'Germany'),
('British Airways', 'BA', 'United Kingdom');
SELECT* FROM Airlines;

INSERT INTO Airports (airport_name, city, country, airport_code)
VALUES
('Indira Gandhi International Airport','Delhi','India','DEL'),
('Helsinki Airport','Helsinki','Finland','HEL'),
('Toronto Pearson International Airport','Toronto','Canada','YYZ'),
('Hamad International Airport','Doha','Qatar','DOH'),
('Heathrow Airport','London','United Kingdom','LHR'),
('Frankfurt Airport','Frankfurt','Germany','FRA'),
('Chhatrapati Shivaji Airport','Mumbai','India','BOM'),
('Vancouver International Airport','Vancouver','Canada','YVR'),
('Charles de Gaulle Airport','Paris','France','CDG'),
('Dubai International Airport','Dubai','UAE','DXB');
SELECT* FROM Airports;

INSERT INTO Flights
(airline_id,source_airport,destination_airport,departure_time,arrival_time,total_seats,ticket_price)
VALUES
(1,1,3,'2026-08-10 10:00','2026-08-10 23:15',280,720.00),
(2,1,2,'2026-08-11 08:15','2026-08-11 15:20',220,650.00),
(3,1,4,'2026-08-12 05:30','2026-08-12 08:40',300,540.00),
(4,3,8,'2026-08-13 12:15','2026-08-13 15:00',260,180.00),
(5,6,5,'2026-08-14 09:30','2026-08-14 11:15',250,210.00),
(6,5,1,'2026-08-15 21:00','2026-08-16 08:00',300,760.00),
(3,4,3,'2026-08-16 14:00','2026-08-16 22:30',280,680.00),
(2,2,5,'2026-08-17 10:00','2026-08-17 12:30',220,240.00),
(4,8,3,'2026-08-18 08:45','2026-08-18 13:10',250,195.00),
(1,7,1,'2026-08-19 06:20','2026-08-19 08:30',180,95.00);
SELECT* FROM Flights ;

INSERT INTO Passengers
(first_name,last_name,gender,nationality,passport_number)
VALUES
('Harminder','Kaur','Female','Indian','P4589211'),
('Rahul','Sharma','Male','Indian','P7845123'),
('Emily','Wilson','Female','Canadian','C4567821'),
('Ahmed','Ali','Male','Qatari','Q1123456'),
('Sophia','Brown','Female','British','B2233445'),
('Liam','Miller','Male','Canadian','C8765432'),
('Noah','Johnson','Male','American','U4561234'),
('Olivia','Taylor','Female','Australian','A9876543'),
('Arjun','Singh','Male','Indian','P7654321'),
('Emma','Thomas','Female','British','B8765123');
SELECT* FROM Passengers ;

INSERT INTO Tickets
(passenger_id,flight_id,seat_number,booking_date,booking_status)
VALUES
(1,1,'12A','2026-07-15','Confirmed'),
(2,2,'8C','2026-07-15','Confirmed'),
(3,4,'14D','2026-07-16','Confirmed'),
(4,3,'6B','2026-07-16','Confirmed'),
(5,5,'19F','2026-07-17','Cancelled'),
(6,4,'10A','2026-07-17','Confirmed'),
(7,6,'21C','2026-07-18','Confirmed'),
(8,8,'3D','2026-07-18','Confirmed'),
(9,7,'15B','2026-07-19','Pending'),
(10,9,'11F','2026-07-20','Confirmed');
SELECT* FROM Tickets ;

INSERT INTO Payments
(ticket_id,payment_method,payment_amount,payment_date)
VALUES
(1,'Credit Card',720.00,'2026-07-15'),
(2,'UPI',650.00,'2026-07-15'),
(3,'Debit Card',180.00,'2026-07-16'),
(4,'Credit Card',540.00,'2026-07-16'),
(5,'Net Banking',210.00,'2026-07-17'),
(6,'UPI',180.00,'2026-07-17'),
(7,'Credit Card',760.00,'2026-07-18'),
(8,'Debit Card',240.00,'2026-07-18'),
(9,'UPI',680.00,'2026-07-19'),
(10,'Credit Card',195.00,'2026-07-20');
SELECT* FROM PAYMENTS;