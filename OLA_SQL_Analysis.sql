-- 1. Retrieve all successful bookings:
CREATE VIEW successful_bookings AS
SELECT * 
FROM bookings WHERE Booking_Status = 'Success';

-- 2. Find the average ride distance for each vehicle type:
CREATE VIEW ride_distance_each_vehicle AS
SELECT Vehicle_Type, AVG(Ride_Distance) as avg_distance 
FROM bookings 
GROUP BY Vehicle_Type;

-- 3. Get the total number of cancelled rides by customers:
CREATE VIEW cancelled_rides_by_customers AS
SELECT COUNT(*) 
FROM bookings 
WHERE Booking_Status = "Canceled by Customer";

-- 4. List the top 5 customers who booked the highest number of rides:
CREATE VIEW customers_with_highest_rides AS
SELECT Customer_ID, COUNT(Booking_ID) as total_rides 
FROM bookings 
GROUP BY Customer_ID 
ORDER BY total_rides DESC 
LIMIT 5;

-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
CREATE VIEW rides_cancelled_by_drivers_PC_issues AS
SELECT COUNT(*) 
FROM bookings 
WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
CREATE VIEW max_min_driver_ratings_for_Prime_Sedan AS
SELECT MAX(Driver_Ratings) as max_rating,
MIN(Driver_Ratings) as min_rating
FROM bookings
WHERE Vehicle_Type = "Prime Sedan";


-- 7. Retrieve all rides where payment was made using UPI:
CREATE VIEW UPI_payment AS
SELECT *
FROM bookings
WHERE Payment_Method = "UPI";

-- 8. Find the average customer rating per vehicle type:
CREATE VIEW avg_rating_per_vehicle_type AS
SELECT Vehicle_Type , AVG(Customer_Rating) as avg_rating
FROM bookings
GROUP BY Vehicle_Type;

-- 9. Calculate the total booking value of rides completed successfully:
CREATE VIEW Total_Successful_Ride_Value AS
SELECT SUM(Booking_Value) as Total_Successful_Ride_Value
FROM bookings
WHERE Booking_Status = "Success";

-- 10. List all incomplete rides along with the reason:
CREATE VIEW incomplete_rides_with_reason AS
SELECT Booking_ID, Incomplete_Rides_Reason
FROM bookings
WHERE Incomplete_Rides = "Yes";


#1. Retrieve all successful bookings:
Select * From Successful_Bookings;

#2. Find the average ride distance for each vehicle type:
Select * from ride_distance_each_vehicle;

#3. Get the total number of cancelled rides by customers:
Select * from cancelled_rides_by_customers;

#4. List the top 5 customers who booked the highest number of rides:
Select * from customers_with_highest_rides;

#5. Get the number of rides cancelled by drivers due to personal and car-related issues:
Select * from rides_cancelled_by_drivers_PC_issues;

#6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
Select * from max_min_driver_ratings_for_Prime_Sedan;

#7. Retrieve all rides where payment was made using UPI:
Select * from UPI_payment;

#8. Find the average customer rating per vehicle type:
Select * from avg_rating_per_vehicle_type;

#9. Calculate the total booking value of rides completed successfully:
Select * from Total_Successful_Ride_Value;

#10. List all incomplete rides along with the reason:
Select * from incomplete_rides_with_reason;





