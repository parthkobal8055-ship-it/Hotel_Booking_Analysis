CREATE DATABASE Hotel_Analysis;
USE Hotel_Analysis;


SELECT COUNT(*) 
FROM hotel_bookings;
DESCRIBE hotel_bookings;


#Q 1: Which hotel type has the highest number of bookings?
SELECT
    Hotel_Type,
    COUNT(*) AS Total_Bookings
FROM hotel_bookings
GROUP BY Hotel_Type
ORDER BY Total_Bookings DESC;


#Q 2: Which customer type generates the highest number of bookings?
SELECT
    Customer_Type,
    COUNT(*) AS Total_Bookings
FROM hotel_bookings
GROUP BY Customer_Type
ORDER BY Total_Bookings DESC;


#Q 3: What is the cancellation rate for each hotel type?
SELECT
    Hotel_Type,
    COUNT(*) AS Total_Bookings,
    SUM(Is_Canceled) AS Canceled_Bookings,
    ROUND(AVG(Is_Canceled) * 100, 2) AS Cancellation_Percentage
FROM hotel_bookings
GROUP BY Hotel_Type
ORDER BY Cancellation_Percentage DESC;


#Q 4: Which hotel type generates the highest total revenue?
SELECT
    Hotel_Type,
    COUNT(*) AS Total_Bookings,
    ROUND(SUM(Revenue_INR), 2) AS Total_Revenue,
    ROUND(AVG(Revenue_INR), 2) AS Average_Revenue
FROM hotel_bookings
GROUP BY Hotel_Type
ORDER BY Total_Revenue DESC;


#Q 5: Which customer types have more than 100 bookings?
SELECT
    Customer_Type,
    COUNT(*) AS Total_Bookings,
    ROUND(AVG(Revenue_INR), 2) AS Average_Revenue
FROM hotel_bookings
GROUP BY Customer_Type
HAVING COUNT(*) > 100
ORDER BY Total_Bookings DESC;

#Q 6: How can we classify bookings based on lead time?
SELECT
    Booking_ID,
    Lead_Time_Days,
    CASE
        WHEN Lead_Time_Days <= 7 THEN 'Last Minute'
        WHEN Lead_Time_Days <= 30 THEN 'Short Lead'
        WHEN Lead_Time_Days <= 90 THEN 'Medium Lead'
        ELSE 'Long Lead'
    END AS Booking_Category,
    Revenue_INR
FROM hotel_bookings
ORDER BY Lead_Time_Days DESC;


#Q 7: Which bookings have revenue greater than the average hotel revenue?
SELECT
    Booking_ID,
    Hotel_Type,
    Revenue_INR
FROM hotel_bookings
WHERE Revenue_INR > (
    SELECT AVG(Revenue_INR)
    FROM hotel_bookings
)
ORDER BY Revenue_INR DESC;


#Q 8: What are the top 5 highest revenue bookings?
SELECT 
Revenue_INR,
Booking_ID,
Hotel_Type,
RANK() OVER( ORDER BY Revenue_INR DESC ) AS Revenue_Rank
FROM Hotel_Bookings
ORDER BY Revenue_Rank, Revenue_INR DESC
limit 5;

#Q 9: Which room types generate the highest revenue?
SELECT
    Room_Type,
    COUNT(*) AS Total_Bookings,
    ROUND(SUM(Revenue_INR), 2) AS Total_Revenue,
    ROUND(AVG(ADR_INR), 2) AS Average_ADR
FROM hotel_bookings
GROUP BY Room_Type
ORDER BY Total_Revenue DESC;

#Q 10: Which meal plans generate the highest revenue?
SELECT
    Meal_Plan,
    COUNT(*) AS Total_Bookings,
    ROUND(SUM(Revenue_INR), 2) AS Total_Revenue,
    ROUND(AVG(Revenue_INR), 2) AS Average_Revenue
FROM hotel_bookings
GROUP BY Meal_Plan
ORDER BY Total_Revenue DESC;


#Q 11: Which market segments generate the highest average revenue?
SELECT
    Market_Segment,
    COUNT(*) AS Total_Bookings,
    ROUND(AVG(Revenue_INR), 2) AS Average_Revenue,
    ROUND(SUM(Revenue_INR), 2) AS Total_Revenue
FROM hotel_bookings
GROUP BY Market_Segment
ORDER BY Average_Revenue DESC;