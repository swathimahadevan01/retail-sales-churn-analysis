CREATE TABLE sales(
    invoice TEXT,stock_code TEXT,description TEXT,quantity INT,
	invoice_date TIMESTAMP,price NUMERIC,customer_id INT,country TEXT
);

COPY sales FROM 'C:/retail/retail_clean.csv'
WITH (FORMAT csv,HEADER true,ENCODING 'UTF8');

SELECT COUNT (*) FROM sales; 

--Montly revenue
SELECT DATE_TRUNC('month', invoice_date)::date AS month, 
       ROUND(SUM(quantity * price), 2) AS revenue, 
       COUNT(DISTINCT invoice) AS orders 
FROM sales 
GROUP BY 1 
ORDER BY 1; 

--Top 10 products
SELECT stock_code, MAX(description) AS product, 
       ROUND(SUM(quantity * price), 2) AS revenue 
FROM sales 
WHERE stock_code ~ '^[0-9]'   -- skips postage, manual entries 
GROUP BY stock_code 
ORDER BY revenue DESC 
LIMIT 10;


--Top 10 countries
SELECT country, 
       ROUND(SUM(quantity * price), 2) AS revenue, 
       ROUND(100 * SUM(quantity * price) / 
             SUM(SUM(quantity * price)) OVER (), 1) AS share_pct 
FROM sales 
GROUP BY country 
ORDER BY revenue DESC 
LIMIT 10;

SELECT * FROM sales
WHERE invoice IN ('581483','541431') AND quantity > 70000;

DELETE FROM sales
WHERE invoice IN ('581483','541431') AND quantity > 70000;


CREATE VIEW customer_status AS 
SELECT customer_id, 
       MAX(invoice_date)::date AS last_purchase, 
       COUNT(DISTINCT invoice) AS orders, 
       SUM(quantity * price) AS revenue, 
       CASE WHEN MAX(invoice_date)::date < 
                 (SELECT MAX(invoice_date)::date FROM sales)-90 
            THEN 'Churned' ELSE 'Active' END AS status 
FROM sales 
GROUP BY customer_id; 


SELECT status, 
       COUNT(*) AS customers, 
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS customer_pct, 
       ROUND(SUM(revenue), 2) AS revenue, 
       ROUND(100 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 1) AS revenue_pct, 
       ROUND(AVG(orders), 1) AS avg_orders 
FROM customer_status 
GROUP BY status;