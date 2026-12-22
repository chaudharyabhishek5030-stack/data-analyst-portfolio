
-- Orders Analysis Using SQL

-- 1. Display all orders
SELECT *
FROM ORDERS;

-- 2. Find total number of orders
SELECT COUNT(*) AS Total_Orders
FROM ORDERS;

-- 3. Calculate total sales
SELECT SUM(AMOUNT) AS Total_Sales
FROM ORDERS;

-- 4. Calculate average order amount
SELECT AVG(AMOUNT) AS Average_Order_Amount
FROM ORDERS;

-- 5. Find orders greater than 5000
SELECT ORDER_ID, CUSTOMER_NAME, AMOUNT
FROM ORDERS
WHERE AMOUNT > 5000;

-- 6. Find highest order amount
SELECT MAX(AMOUNT) AS Highest_Order
FROM ORDERS;

-- 7. Find customer-wise total spending
SELECT CUSTOMER_NAME, SUM(AMOUNT) AS Total_Spending
FROM ORDERS
GROUP BY CUSTOMER_NAME
ORDER BY Total_Spending DESC;

-- 8. Find customers whose spending is above average
SELECT CUSTOMER_NAME, SUM(AMOUNT) AS Total_Spending
FROM ORDERS
GROUP BY CUSTOMER_NAME
HAVING SUM(AMOUNT) > (
    SELECT AVG(AMOUNT)
    FROM ORDERS
);

-- 9. Rank orders by amount
SELECT
    ORDER_ID,
    CUSTOMER_NAME,
    AMOUNT,
    RANK() OVER (ORDER BY AMOUNT DESC) AS Order_Rank
FROM ORDERS;

-- 10. Find the second-highest order amount
SELECT MAX(AMOUNT) AS Second_Highest_Amount
FROM ORDERS
WHERE AMOUNT < (
    SELECT MAX(AMOUNT)
    FROM ORDERS
);


