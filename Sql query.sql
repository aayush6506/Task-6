SELECT *
FROM "Online Sales Data"
LIMIT 5;

SELECT
    strftime('%Y', Date) AS Year,
    strftime('%m', Date) AS Month,
    SUM("Total Revenue") AS Total_Revenue,
    COUNT(DISTINCT "Transaction ID") AS Order_Volume
FROM "Online Sales Data"
GROUP BY
    strftime('%Y', Date),
    strftime('%m', Date)
ORDER BY
    Year,
    Month;

SELECT
    strftime('%Y', "Date") AS Year,
    strftime('%m', "Date") AS Month,
    SUM("Total Revenue") AS Total_Revenue
FROM "Online Sales Data"
GROUP BY
    strftime('%Y', "Date"),
    strftime('%m', "Date")
ORDER BY
    Total_Revenue DESC
LIMIT 3;

SELECT
    strftime('%Y-%m', "Date") AS Month,
    SUM("Total Revenue") AS Revenue
FROM "Online Sales Data"
GROUP BY strftime('%Y-%m', "Date")
ORDER BY Month;

SELECT
    strftime('%Y-%m', "Date") AS Month,
    COUNT(DISTINCT "Transaction ID") AS Order_Volume
FROM "Online Sales Data"
GROUP BY strftime('%Y-%m', "Date")
ORDER BY Month;	
	