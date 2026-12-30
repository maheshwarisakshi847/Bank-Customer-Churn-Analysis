CREATE DATABASE BANK_CUSTOMER_CHURN
SELECT * FROM Bank_Churn_Data;
--What percentage of customers have left the bank?
SELECT
    COUNT(CustomerID) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS Stayed_Customers,
    ROUND(
        CAST(SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS FLOAT) * 100.0
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate
FROM Bank_Churn_Data;

--Which country has the highest customer churn?
SELECT 
    Geography,
    COUNT(CustomerID) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) AS Stayed_Customers,
    ROUND(
        CAST(SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS FLOAT) * 100.0
        / COUNT(CustomerID),
        2
    ) AS Churn_Rate_ByCountry
FROM Bank_Churn_Data
GROUP BY Geography
ORDER BY Churn_Rate_ByCountry DESC;

--Do male and female customers churn differently?

SELECT
    Gender,
    COUNT(CustomerId) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0  AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate
FROM Bank_Churn_Data
GROUP BY Gender
ORDER BY Churn_Rate DESC;

--Which age group has the highest churn rate?
SELECT
    Age_Group,
    COUNT(CustomerId) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate
FROM Bank_Churn_Data
GROUP BY Age_Group
ORDER BY Churn_Rate DESC;

--Do inactive customers leave more often?

SELECT
    IsActiveMember,
    COUNT(CustomerId) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate
FROM Bank_Churn_Data
GROUP BY IsActiveMember
ORDER BY Churn_Rate DESC;

--Does product ownership affect churn?
SELECT
    NumOfProducts,
    COUNT(CustomerId) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate
FROM Bank_Churn_Data
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

--Does income level influence churn?
SELECT
    Salary_Band,
    COUNT(CustomerId) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0  AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate
FROM Bank_Churn_Data
GROUP BY Salary_Band
ORDER BY Churn_Rate DESC;

--Do customers with poor credit scores churn more?
SELECT
    Credit_Score_Band,
    COUNT(CustomerId) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0  AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate
FROM Bank_Churn_Data
GROUP BY Credit_Score_Band
ORDER BY Churn_Rate DESC;

--Does customer loyalty (years with bank) affect churn?

SELECT
    Tenure,
    COUNT(CustomerId) AS Total_Customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0  AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate
FROM Bank_Churn_Data
GROUP BY Tenure
ORDER BY Churn_Rate DESC;

--Does account balance influence customer churn?

SELECT
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance < 50000 THEN 'Low Balance'
        WHEN Balance < 100000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END AS Balance_Group,

    COUNT(CustomerId) AS Total_Customers,

    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,

    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate

FROM Bank_Churn_Data

GROUP BY
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance < 50000 THEN 'Low Balance'
        WHEN Balance < 100000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END

ORDER BY Churn_Rate DESC;


--Which customer segment is most at risk of churn?
SELECT
    Geography,
    Age_Group,
    IsActiveMember,
    NumOfProducts,

    COUNT(CustomerId) AS Total_Customers,

    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS Churned_Customers,

    ROUND(CAST(
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 AS FLOAT)
        / COUNT(CustomerId),
        2
    ) AS Churn_Rate

FROM Bank_Churn_Data

GROUP BY
    Geography,
    Age_Group,
    IsActiveMember,
    NumOfProducts

ORDER BY Churn_Rate DESC;