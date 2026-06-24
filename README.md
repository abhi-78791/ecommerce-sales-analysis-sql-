# Brazilian E-Commerce Sales Analysis using SQL

## Project Overview

This project analyzes a real-world Brazilian E-Commerce dataset using MySQL to uncover business insights related to sales performance, customer behavior, payment preferences, delivery efficiency, and customer satisfaction.

The objective of this project was to demonstrate how SQL can be used not only for data retrieval but also for generating actionable business intelligence that supports data-driven decision-making.

---

## Dataset

The dataset contains information about:

* Customers
* Orders
* Order Items
* Products
* Sellers
* Payments
* Reviews
* Geolocation Data
* Product Category Translations

The analysis was performed using multiple relational tables connected through primary and foreign keys.

---

## Business Questions Solved

### Sales & Revenue Analysis

* How much revenue is generated each month?
* What are the month-over-month revenue growth trends?
* Which periods generate the highest revenue?

### Customer Analysis

* What percentage of customers make repeat purchases?
* How many orders does each customer place?

### Order Pattern Analysis

* Which weekdays generate the highest number of orders?
* Are there any customer purchasing patterns?

### Payment Analysis

* Which payment methods are most frequently used?
* Which payment methods contribute the most revenue?

### Customer Satisfaction Analysis

* What is the distribution of customer review ratings?
* How satisfied are customers with their purchases?

### Delivery Performance Analysis

* What is the average delivery time?
* How efficient is the fulfillment process?

---

## SQL Concepts Used

### Data Cleaning & Quality Checks

* Duplicate Detection
* Null Value Analysis
* Data Validation

### SQL Techniques

* Joins (INNER JOIN, LEFT JOIN)
* Common Table Expressions (CTEs)
* Subqueries
* Aggregate Functions
* Window Functions

  * LAG()
  * RANK()
* Date Functions
* Conditional Aggregation
* GROUP BY & HAVING
* CASE Statements

---

# Key Business Insights

## Revenue Growth Trends

* Revenue showed strong growth throughout 2017 and 2018.
* November 2017 recorded the highest Month-over-Month growth of **53.57%**, likely driven by Black Friday promotions.
* Revenue declined by **26.9% in December 2017**, indicating that promotional campaigns shifted customer purchases earlier.
* Monthly revenue remained consistently above **1 million** during most of 2018, suggesting a stable growth phase.

### Business Impact

The business can maximize revenue by increasing inventory availability and marketing investment during major promotional events.

---

## Customer Retention Analysis

### Repeat Customer Rate

**3.12%**

### Insight

The platform successfully acquires new customers, but customer retention remains relatively low.

### Recommendation

* Introduce loyalty programs.
* Offer personalized promotions.
* Implement customer re-engagement campaigns.

---

## Delivery Performance

### Average Delivery Time

**12.5 Days**

### Insight

Delivery speed directly influences customer satisfaction and repeat purchases.

### Recommendation

Optimize logistics and fulfillment operations to reduce delivery times and improve customer experience.

---

## Customer Ordering Behavior

### Orders by Weekday

| Day       | Orders |
| --------- | -----: |
| Monday    | 16,196 |
| Tuesday   | 15,963 |
| Wednesday | 15,552 |
| Thursday  | 14,761 |
| Friday    | 14,122 |
| Sunday    | 11,960 |
| Saturday  | 10,887 |

### Insight

Customers place more orders during weekdays, particularly Monday and Tuesday.

### Recommendation

Schedule promotional campaigns and targeted advertisements during high-conversion weekdays.

---

## Payment Method Analysis

| Payment Type | Usage % |
| ------------ | ------: |
| Credit Card  |  73.92% |
| Boleto       |  19.04% |
| Voucher      |   5.56% |
| Debit Card   |   1.47% |

### Insight

Credit cards dominate customer transactions and generate the majority of platform revenue.

### Recommendation

Optimize the credit card payment journey to improve conversion rates and reduce checkout abandonment.

---

## Customer Satisfaction Analysis

### Review Distribution

| Rating  | Percentage |
| ------- | ---------: |
| 5 Stars |     57.78% |
| 4 Stars |     19.29% |
| 3 Stars |      8.24% |
| 2 Stars |      3.18% |
| 1 Star  |     11.51% |

### Insight

More than 77% of reviews are either 4-star or 5-star ratings, indicating a generally positive customer experience.

### Recommendation

Analyze low-rated reviews to identify recurring customer pain points and service improvement opportunities.

---

# Project Outcomes

Through this project, I was able to:

* Transform raw transactional data into business insights.
* Apply advanced SQL techniques to solve real business problems.
* Analyze customer behavior and purchasing trends.
* Measure operational efficiency through delivery analysis.
* Build business-focused dashboards and KPI reports.

---

# Skills Demonstrated

* MySQL
* Data Analysis
* Business Intelligence
* Data Cleaning
* Data Quality Auditing
* Exploratory Data Analysis (EDA)
* KPI Development
* Window Functions
* CTEs
* Advanced SQL Queries
* Business Reporting

---

## Author

Preetham Puli

Aspiring Data Analyst | SQL | MySQL | Java | Spring Boot

Passionate about transforming data into actionable business insights through analytics and problem-solving.
