create database Airport;
use airport;
CREATE TABLE Airport (
    AirportID INT PRIMARY KEY,
    AirportName VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50),
    AirportCode VARCHAR(10)
);
CREATE TABLE Airline (
    AirlineID INT PRIMARY KEY,
    AirlineName VARCHAR(100),
    AirlineCode VARCHAR(10)
);
CREATE TABLE Aircraft (
    AircraftID INT PRIMARY KEY,
    AirlineID INT,
    Model VARCHAR(50),
    Capacity INT,
    FOREIGN KEY (AirlineID) REFERENCES Airline(AirlineID)
);
CREATE TABLE Flight (
    FlightID INT PRIMARY KEY,
    FlightNumber VARCHAR(20),
    AirlineID INT,
    AircraftID INT,
    DepartureAirportID INT,
    ArrivalAirportID INT,
    DepartureTime DATETIME,
    ArrivalTime DATETIME,
    FOREIGN KEY (AirlineID) REFERENCES Airline(AirlineID),
    FOREIGN KEY (AircraftID) REFERENCES Aircraft(AircraftID),
    FOREIGN KEY (DepartureAirportID) REFERENCES Airport(AirportID),
    FOREIGN KEY (ArrivalAirportID) REFERENCES Airport(AirportID)
);
CREATE TABLE Passenger (
    PassengerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Gender VARCHAR(10),
    DOB DATE,
    Phone VARCHAR(15),
    Email VARCHAR(100)
);
CREATE TABLE Booking (
    BookingID INT PRIMARY KEY,
    PassengerID INT,
    FlightID INT,
    BookingDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID),
    FOREIGN KEY (FlightID) REFERENCES Flight(FlightID)
);
CREATE TABLE Ticket (
    TicketID INT PRIMARY KEY,
    BookingID INT,
    SeatNumber VARCHAR(10),
    TicketPrice DECIMAL(10,2),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID)
);
CREATE TABLE BoardingPass (
    BoardingPassID INT PRIMARY KEY,
    TicketID INT,
    GateID INT,
    BoardingTime DATETIME,
    FOREIGN KEY (TicketID) REFERENCES Ticket(TicketID)
);
CREATE TABLE Gate (
    GateID INT PRIMARY KEY,
    GateNumber VARCHAR(10),
    TerminalID INT
);
CREATE TABLE Terminal (
    TerminalID INT PRIMARY KEY,
    TerminalName VARCHAR(50),
    AirportID INT,
    FOREIGN KEY (AirportID) REFERENCES Airport(AirportID)
);
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Position VARCHAR(50),
    Salary DECIMAL(10,2),
    AirportID INT,
    FOREIGN KEY (AirportID) REFERENCES Airport(AirportID)
);
CREATE TABLE Baggage (
    BaggageID INT PRIMARY KEY,
    PassengerID INT,
    Weight DECIMAL(5,2),
    Status VARCHAR(20),
    FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID)
);
CREATE TABLE Runway (
    RunwayID INT PRIMARY KEY,
    AirportID INT,
    RunwayNumber VARCHAR(20),
    Length INT,
    FOREIGN KEY (AirportID) REFERENCES Airport(AirportID)
);
CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    BookingID INT,
    Amount DECIMAL(10,2),
    PaymentDate DATE,
    PaymentMethod VARCHAR(30),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID)
);
CREATE TABLE FlightSchedule (
    ScheduleID INT PRIMARY KEY,
    FlightID INT,
    ScheduleDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (FlightID) REFERENCES Flight(FlightID)
);
INSERT INTO Airport VALUES
(1,'Chennai International Airport','Chennai','India','MAA'),
(2,'Indira Gandhi International Airport','Delhi','India','DEL'),
(3,'Kempegowda International Airport','Bangalore','India','BLR');
 -- 1
INSERT INTO Airline VALUES
(101,'IndiGo','6E'),
(102,'Air India','AI'),
(103,'SpiceJet','SG');
-- 2
INSERT INTO Aircraft VALUES
(1,101,'Airbus A320',180),
(2,102,'Boeing 737',160),
(3,103,'Airbus A321',220);
-- 3
INSERT INTO Terminal VALUES
(1,'Terminal 1',1),
(2,'Terminal 2',2),
(3,'Terminal 1',3);
-- 4
INSERT INTO Flight VALUES
(1001,'6E101',101,1,1,2,'2026-06-20 08:00:00','2026-06-20 10:30:00'),
(1002,'AI202',102,2,2,3,'2026-06-20 12:00:00','2026-06-20 14:15:00'),
(1003,'SG303',103,3,3,1,'2026-06-20 16:00:00','2026-06-20 18:30:00');
-- 6
INSERT INTO Passenger VALUES
(1,'Akash','Kumar','Male','2004-05-15','9876543210','akash@gmail.com'),
(2,'Rahul','Sharma','Male','2000-02-10','9876543211','rahul@gmail.com'),
(3,'Priya','Singh','Female','2001-09-25','9876543212','priya@gmail.com');
-- 7
INSERT INTO Booking VALUES
(501,1,1001,'2026-06-18','Confirmed'),
(502,2,1002,'2026-06-18','Confirmed'),
(503,3,1003,'2026-06-19','Pending');
-- 8
INSERT INTO Ticket VALUES
(9001,501,'A12',5000.00),
(9002,502,'B15',6500.00),
(9003,503,'C10',4500.00);
-- 9
INSERT INTO BoardingPass VALUES
(1,9001,1,'2026-06-20 07:30:00'),
(2,9002,3,'2026-06-20 11:30:00'),
(3,9003,4,'2026-06-20 15:30:00');
-- 10
INSERT INTO Employee VALUES
(1,'Suresh','Kumar','Manager',60000,1),
(2,'Ravi','Patel','Security Officer',35000,2),
(3,'Anita','Roy','Ground Staff',30000,3);
-- 11
INSERT INTO Baggage VALUES
(1,1,15.50,'Checked-In'),
(2,2,12.75,'Loaded'),
(3,3,18.20,'Pending');
-- 12
INSERT INTO Runway VALUES
(1,1,'RWY-01',4000),
(2,2,'RWY-02',4500),
(3,3,'RWY-03',4200);
-- 13
INSERT INTO Payment VALUES
(1,501,5000.00,'2026-06-18','UPI'),
(2,502,6500.00,'2026-06-18','Credit Card'),
(3,503,4500.00,'2026-06-19','Net Banking');
-- 14
INSERT INTO FlightSchedule VALUES
(1,1001,'2026-06-20','On Time'),
(2,1002,'2026-06-20','Delayed'),
(3,1003,'2026-06-20','Scheduled');

SELECT
    p.FirstName,
    p.LastName,
    f.FlightNumber,
    a.AirlineName,
    t.SeatNumber,
    pay.Amount
FROM Passenger p
JOIN Booking b ON p.PassengerID = b.PassengerID
JOIN Flight f ON b.FlightID = f.FlightID
JOIN Airline a ON f.AirlineID = a.AirlineID
JOIN Ticket t ON b.BookingID = t.BookingID
JOIN Payment pay ON b.BookingID = pay.BookingID;

CREATE TABLE Airport (
    AirportID INT PRIMARY KEY,
    AirportName VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50)
);
ALTER TABLE Passenger
ADD CONSTRAINT chk_age
CHECK (Age > 0);
INSERT INTO Passenger VALUES
(1,'Akash',20,'P1001'),
(2,'Rahul',25,'P1002'),
(3,'Priya',22,'P1003'),
(4,'Karan',28,'P1004'),
(5,'Anu',24,'P1005');
UPDATE Flight
SET FlightStatus='Delayed'
WHERE FlightID=101;
UPDATE Flight
SET TicketPrice = TicketPrice * 1.10
WHERE Destination <> 'India';
DELETE FROM Booking
WHERE Status='Cancelled';
INSERT INTO Flight
VALUES
(101,'AirIndia101',1,'Chennai',
'Delhi','2026-07-01 10:00',
5000,'Scheduled');
SELECT *
FROM Flight
WHERE Source='Chennai';
SELECT *
FROM Passenger
WHERE Age > 50;
SELECT *
FROM Flight
ORDER BY DepartureTime;
SELECT *
FROM Flight
WHERE TicketPrice > 5000;
SELECT P.*
FROM Passenger P
JOIN Booking B
ON P.PassengerID=B.PassengerID
JOIN Flight F
ON B.FlightID=F.FlightID
WHERE F.Destination='Mumbai';
SELECT *
FROM Flight
WHERE FlightStatus='Delayed';
SELECT *
FROM Booking
WHERE BookingDate > '2026-01-01';
SELECT *
FROM Passenger
WHERE PassengerName LIKE 'A%';
SELECT FlightID,
       COUNT(*) AS PassengerCount
FROM Booking
GROUP BY FlightID
HAVING COUNT(*) > 100;
SELECT FlightID,
       SUM(F.TicketPrice) AS Revenue
FROM Booking B
JOIN Flight F
ON B.FlightID=F.FlightID
GROUP BY FlightID;
SELECT Destination,
       COUNT(*) AS TotalFlights
FROM Flight
GROUP BY Destination
HAVING COUNT(*) > 5;
SELECT Source,
       Destination,
       AVG(TicketPrice) AS AvgPrice
FROM Flight
GROUP BY Source, Destination;

SELECT P.PassengerName,
       F.FlightName
FROM Passenger P
INNER JOIN Booking B
ON P.PassengerID=B.PassengerID
INNER JOIN Flight F
ON B.FlightID=F.FlightID;

SELECT F.FlightName,
       A.AirportName
FROM Flight F
LEFT JOIN Airport A
ON F.AirportID=A.AirportID;

SELECT *
FROM Flight F
RIGHT JOIN Booking B
ON F.FlightID=B.FlightID;

SELECT P1.PassengerName,
       P2.PassengerName,
       B1.FlightID
FROM Booking B1
JOIN Booking B2
ON B1.FlightID=B2.FlightID
AND B1.PassengerID<>B2.PassengerID
JOIN Passenger P1
ON B1.PassengerID=P1.PassengerID
JOIN Passenger P2
ON B2.PassengerID=P2.PassengerID;

SELECT A.AirportName,
       F.FlightName,
       P.PassengerName
FROM Airport A
JOIN Flight F
ON A.AirportID=F.AirportID
JOIN Booking B
ON F.FlightID=B.FlightID
JOIN Passenger P
ON B.PassengerID=P.PassengerID;

SELECT *
FROM Passenger
WHERE PassengerID IN
(
    SELECT PassengerID
    FROM Booking B
    JOIN Flight F
    ON B.FlightID=F.FlightID
    WHERE F.TicketPrice =
    (
        SELECT MAX(TicketPrice)
        FROM Flight
    )
);

 SELECT *
FROM Flight
WHERE TicketPrice >
(
    SELECT AVG(TicketPrice)
    FROM Flight
);

CREATE PROCEDURE AddPassenger
    @id INT,
    @name VARCHAR(100),
    @age INT,
    @passport VARCHAR(50)
AS
BEGIN
    INSERT INTO Passenger
    VALUES(@id,@name,@age,@passport);
END;

EXEC AddPassenger
1,'Akash',20,'P1001';

CREATE PROCEDURE UpdateFlightStatus
    @FlightID INT,
    @Status VARCHAR(20)
AS
BEGIN
    UPDATE Flight
    SET FlightStatus=@Status
    WHERE FlightID=@FlightID;
END;

CREATE FUNCTION CalculateFare
(
    @Fare DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Fare + (@Fare * 0.18);
END;

CREATE TABLE BookingHistory
(
    BookingID INT,
    Status VARCHAR(20)
);

CREATE TRIGGER trg_CancelBooking
ON Booking
AFTER DELETE
AS
BEGIN
    INSERT INTO BookingHistory
    SELECT BookingID, Status
    FROM deleted;
END;

CREATE TABLE FlightSeats
(
    FlightID INT,
    AvailableSeats INT
);

CREATE TRIGGER trg_UpdateSeats
ON Booking
AFTER INSERT
AS
BEGIN
    UPDATE FlightSeats
    SET AvailableSeats =
        AvailableSeats - 1
    WHERE FlightID IN
    (
        SELECT FlightID
        FROM inserted
    );
END;