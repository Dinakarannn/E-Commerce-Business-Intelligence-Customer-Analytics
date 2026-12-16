SELECT *
FROM ecommerce_analytics.product_category_name_translation
LIMIT 10;
USE ecommerce_analytics;
SHOW TABLES;
SELECT COUNT(*)
FROM ecommerce_analytics.olist_orders_dataset;
SELECT SUM(payment_value) AS total_revenue
FROM ecommerce_analytics.olist_order_payments_dataset;
SELECT COUNT(DISTINCT customer_unique_id) AS total_customers
FROM ecommerce_analytics.olist_customers_dataset;
SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    SUM(payment_value) AS total_amount
FROM ecommerce_analytics.olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_transactions DESC;
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM ecommerce_analytics.olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;
SELECT
    ROUND(SUM(payment_value) / COUNT(DISTINCT order_id), 2)
    AS average_order_value
FROM ecommerce_analytics.olist_order_payments_dataset;
SELECT
    p.product_category_name,
    COUNT(oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM ecommerce_analytics.olist_order_items_dataset oi
JOIN ecommerce_analytics.olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    product_category_name,
    product_category_name_english
FROM ecommerce_analytics.product_category_name_translation
LIMIT 10;
DESCRIBE ecommerce_analytics.product_category_name_translation;
SELECT
    `ï»¿product_category_name`,
    product_category_name_english
FROM ecommerce_analytics.product_category_name_translation
LIMIT 10;
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(order_id) AS total_orders
FROM ecommerce_analytics.olist_orders_dataset
GROUP BY month
ORDER BY month;
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    ROUND(SUM(p.payment_value), 2) AS monthly_revenue
FROM ecommerce_analytics.olist_orders_dataset o
JOIN ecommerce_analytics.olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;
SELECT
    c.customer_unique_id,
    ROUND(SUM(p.payment_value), 2) AS total_spent
FROM ecommerce_analytics.olist_customers_dataset c
JOIN ecommerce_analytics.olist_orders_dataset o
    ON c.customer_id = o.customer_id
JOIN ecommerce_analytics.olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;
SELECT
    ROUND(
        AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)),
        2
    ) AS average_delivery_days
FROM ecommerce_analytics.olist_orders_dataset
WHERE order_status = 'delivered';
SELECT
    s.seller_id,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM ecommerce_analytics.olist_sellers_dataset s
JOIN ecommerce_analytics.olist_order_items_dataset oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_id
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM ecommerce_analytics.olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score DESC;
SELECT COUNT(*)
FROM ecommerce_analytics.olist_order_reviews_dataset;
SELECT
    ROUND(SUM(freight_value), 2) AS total_shipping_cost,
    ROUND(AVG(freight_value), 2) AS average_shipping_cost
FROM ecommerce_analytics.olist_order_items_dataset;
SELECT
    payment_installments,
    COUNT(*) AS total_transactions
FROM ecommerce_analytics.olist_order_payments_dataset
GROUP BY payment_installments
ORDER BY total_transactions DESC
LIMIT 10;
SELECT
    ROUND(
        SUM(CASE WHEN order_status = 'delivered' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS delivery_success_percentage
FROM ecommerce_analytics.olist_orders_dataset;
SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_estimated_delivery_date
            )
        ), 2
    ) AS average_delivery_delay_days
FROM ecommerce_analytics.olist_orders_dataset
WHERE order_status = 'delivered';
SELECT
    ROUND(
        SUM(
            CASE
                WHEN order_delivered_customer_date > order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS late_delivery_percentage
FROM ecommerce_analytics.olist_orders_dataset
WHERE order_status = 'delivered';
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM ecommerce_analytics.olist_customers_dataset
GROUP BY customer_state
ORDER BY total_customers DESC
LIMIT 10;
SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value), 2) AS total_revenue
FROM ecommerce_analytics.olist_customers_dataset c
JOIN ecommerce_analytics.olist_orders_dataset o
    ON c.customer_id = o.customer_id
JOIN ecommerce_analytics.olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT
        customer_unique_id
    FROM ecommerce_analytics.olist_customers_dataset c
    JOIN ecommerce_analytics.olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY customer_unique_id
    HAVING COUNT(o.order_id) > 1
) AS repeat_buyers;
SELECT
    p.product_category_name,
    COUNT(oi.product_id) AS total_items_sold
FROM ecommerce_analytics.olist_order_items_dataset oi
JOIN ecommerce_analytics.olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 10;