DELIMITER //

CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS MaxQuantity
    FROM Orders;
END //

CREATE PROCEDURE AddBooking(
IN bookingID INT,
IN customerID INT,
IN bookingDate DATE,
IN tableNumber INT
)
BEGIN

INSERT INTO Bookings
(
BookingID,
CustomerID,
BookingDate,
TableNumber
)
VALUES
(
bookingID,
customerID,
bookingDate,
tableNumber
);

SELECT 'New booking added' AS Confirmation;

END //

CREATE PROCEDURE UpdateBooking(
IN bookingID INT,
IN bookingDate DATE
)
BEGIN

UPDATE Bookings
SET BookingDate = bookingDate
WHERE BookingID = bookingID;

SELECT 'Booking updated' AS Confirmation;

END //

CREATE PROCEDURE CancelBooking(
IN bookingID INT
)
BEGIN

DELETE FROM Bookings
WHERE BookingID = bookingID;

SELECT 'Booking cancelled' AS Confirmation;

END //

CREATE PROCEDURE ManageBooking(
IN bookingDate DATE,
IN tableNumber INT
)
BEGIN

DECLARE bookingCount INT;

SELECT COUNT(*)
INTO bookingCount
FROM Bookings
WHERE BookingDate = bookingDate
AND TableNumber = tableNumber;

IF bookingCount > 0 THEN

SELECT 'Table is already booked'
AS BookingStatus;

ELSE

SELECT 'Table is available'
AS BookingStatus;

END IF;

END //

DELIMITER ;