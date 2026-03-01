use warehouse compute_wh;
create or replace database sales_db;
use database sales_db;
create or replace schema sales_schema;
use schema sales_schema;


-- Create a Sample Sales Table
CREATE OR REPLACE TABLE SALES_DB.SALES_SCHEMA.SALES_DATA (
    ORDER_ID INT,
    ORDER_DATE DATE,
    REGION STRING,
    PRODUCT STRING,
    QUANTITY INT,
    PRICE FLOAT
);

INSERT INTO SALES_DB.SALES_SCHEMA.SALES_DATA VALUES 
(1, '2024-01-15', 'North', 'Laptop', 2, 1200),
(2, '2024-02-10', 'South', 'Mouse', 10, 15),
(3, '2024-02-20', 'East', 'Keyboard', 5, 30),
(4, '2024-03-05', 'West', 'Monitor', 3, 150),
(5, '2024-03-18', 'North', 'Laptop', 1, 1200),
(6, '2024-04-20', 'West', 'Headset', 5, 1000);


select * from sales_data;
--sales by region
select region,sum(quantity * price) as total_sales from sales_data
group by region;

--monthly revenue trends

select date_part(month,order_date) as order_month,sum(quantity * price) as total_sales from sales_data
group by order_month;



SELECT DATE_TRUNC('month', CURRENT_DATE());

SELECT DATE_TRUNC('month', ORDER_DATE) AS MONTH,
       SUM(QUANTITY * PRICE) AS MONTHLY_REVENUE
FROM SALES_DB.SALES_SCHEMA.SALES_DATA
GROUP BY MONTH
--DATE_TRUNC('month', ORDER_DATE)
ORDER BY MONTH;

--product performance

select product,sum(quantity) as total_quantity,sum(quantity * price) as total_revenue from sales_data
group by product;

---creating views for poweBI
create or replace view sales_by_region 
AS
select region,
        sum(quantity * price) as total_sales 
from sales_data
group by region;

create or replace view monthly_revenue_trends
AS
SELECT DATE_TRUNC('month', ORDER_DATE) AS MONTH,
       SUM(QUANTITY * PRICE) AS MONTHLY_REVENUE
FROM SALES_DB.SALES_SCHEMA.SALES_DATA
GROUP BY MONTH
--DATE_TRUNC('month', ORDER_DATE)
ORDER BY MONTH;

create or replace view product_performance
AS
select product,
    sum(quantity) as total_quantity,
    sum(quantity * price) as total_revenue 
from sales_data
group by product;

