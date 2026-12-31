# Bank Customer Churn Analysis

## About the Project

Customer churn is an important concern for banks, as losing existing customers can affect business growth and customer relationships.

In this project, I analyzed a bank customer dataset to understand customer churn patterns and identify the segments where customer exits were more common.

I used Excel for initial data review, SQL to perform the analysis, and Power BI to create an interactive dashboard. The main focus was to explore how factors such as geography, age, customer activity, and the number of products held relate to customer churn.

## Project Objectives

The main objectives of this project were to:

- Calculate the overall customer churn rate.
- Understand churn patterns across different geographical regions.
- Analyze customer churn based on age and gender.
- Compare churn among active and inactive customers.
- Explore whether the number of products held is associated with customer churn.
- Present the findings through an interactive Power BI dashboard.

## Tools Used

| Tool | How I Used It |
|---|---|
| Excel | Initial data review and validation |
| SQL | Data analysis and answering business questions |
| Power BI | Creating an interactive dashboard and visualizing findings |

## Dataset Overview

The dataset contains information about bank customers, including their demographic details, account information, and customer exit status.

Some of the important columns used in the analysis include:

- Geography
- Gender
- Age
- Balance
- Number of Products
- IsActiveMember
- HasCrCard
- Exited

The `Exited` column indicates whether a customer left the bank:

- `1` – Customer exited
- `0` – Customer stayed

## Project Approach

### 1. Data Review Using Excel

I started by reviewing the dataset to understand its structure, columns, and values. I also performed initial checks to prepare the data for analysis.

### 2. SQL Analysis

I used SQL to explore the dataset and answer different business questions related to customer churn.

Some of the areas I analyzed were:

- Overall customer count and churn rate.
- Churn rate across different geographical regions.
- Customer churn by age group and gender.
- Churn patterns among active and inactive customers.
- Churn based on the number of products held by customers.

### 3. Power BI Dashboard

After completing the SQL analysis, I used Power BI to build an interactive dashboard.

The dashboard helps explore customer churn across different segments, including geography, age groups, customer activity, and product ownership.

It also allows users to filter the data and understand how churn patterns change across customer groups.

![Bank Customer Churn Dashboard](images/PowerBI.png)

## Key Findings

Here are some of the important observations from my analysis:

- **Overall Churn:** Approximately 20.37% of customers in the dataset had exited the bank.
- **Geography:** Germany recorded the highest churn rate among the geographical segments analyzed.
- **Customer Activity:** Inactive customers showed a higher churn rate compared with active customers.
- **Number of Products:** Customers holding only one product represented the highest-churn product segment.
- **Age Group:** Middle-aged customers showed comparatively higher churn in the analysis.

These observations helped identify customer segments that may need more attention from the bank.

## Business Recommendations

Based on the findings, a few possible actions could help the bank improve customer retention:

- Look into the reasons behind higher customer churn in Germany.
- Introduce engagement campaigns for inactive customers.
- Understand the needs of customers holding only one product and explore relevant product offerings.
- Develop targeted retention strategies for age groups with higher churn.
- Monitor customer churn regularly to identify changes in customer behavior.

These are recommendations based on the observed patterns. Further analysis would be needed to understand the actual reasons behind customer exits.

## Project Files

| File Name | Description |
|---|---|
| `Bank_Customer_Churn.xlsx` | Dataset used for the analysis |
| `Bank_Churn_Data.sql` | SQL queries used in the project |
| `Bank_Churn_Data_Dictionary.xlsx` | Description of dataset columns |
| `Bank_Customer_Churn.pbix` | Power BI dashboard |

## Skills Demonstrated

- Excel
- SQL
- Power BI
- Data Cleaning and Validation
- Exploratory Data Analysis
- Data Visualization
- Customer Churn Analysis
- Business Insights

## Conclusion

Working on this project helped me understand how customer data can be used to identify churn patterns and explore factors associated with customer exits.

By combining Excel, SQL, and Power BI, I was able to analyze customer segments, identify important trends, and present the findings through an interactive dashboard.

This project gave me practical experience in using data analytics tools to solve a business problem.
