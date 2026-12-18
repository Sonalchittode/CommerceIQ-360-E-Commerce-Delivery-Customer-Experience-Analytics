SELECT * FROM tekloomy.`lecture-file (2)`;
USE tekloomy;
RENAME TABLE `lecture-file (2)` TO Delivery;
commit;

SELECT * FROM Delivery;

-- Total orders and delivered sales.
SELECT COUNT(order_id) from Delivery;

SELECT COUNT(order_id) from Delivery
WHERE order_status = 'Delivered';

SELECT COUNT(order_status) from Delivery
WHERE order_status = 'Delivered';

-- Monthly sales trends.
SELECT MONTH(order_date) as sales_month, COUNT(order_id)
from Delivery
GROUP BY sales_month
ORDER BY sales_month;

-- Sales by product category.
SELECT count(order_id) , product_category from Delivery 
GROUP BY product_category;

-- Sales by customer region.
SELECT count(order_id) , customer_region from Delivery 
GROUP BY customer_region;

-- Delayed deliveries.
SELECT distinct(order_status) from Delivery;

SELECT count(order_id) as 'Delayed deliveries'
from Delivery
where promised_delivery_date != actual_delivery_date;

-- Delivery performance by partner.
SELECT count(order_id) , delivery_partner
from Delivery
GROUP BY delivery_partner;

-- Average customer ratings.
SELECT ROUND(AVG(review_score), 2) AS avg_customer_rating
FROM Delivery;

-- Relationships between delivery delays and customer reviews.
SELECT count(order_id) as 'Delayed deliveries', review_score
FROM Delivery
where promised_delivery_date != actual_delivery_date
GROUP BY review_score;











