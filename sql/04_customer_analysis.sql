-- Analysis 4.1: Unique Customer Count

SELECT
    COUNT(customer_id) AS total_customer_records,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;
-- Analysis 4.2: Customer Distribution by State

SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers
GROUP BY customer_state
ORDER BY unique_customers DESC
LIMIT 10;
-- Analysis 4.3: Sales Performance by City

SELECT
    c.customer_city AS city,
    c.customer_state AS state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_city, c.customer_state
ORDER BY total_sales DESC
LIMIT 10;
-- Analysis 4.4: Repeat Customer Analysis

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;
-- Analysis 4.5: Repeat Purchase Rate

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers AS c
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)

SELECT
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN total_orders = 1 THEN 1
        ELSE 0
    END) AS one_time_customers,

    SUM(CASE
        WHEN total_orders > 1 THEN 1
        ELSE 0
    END) AS repeat_customers,

    ROUND(
        100.0 * SUM(CASE
            WHEN total_orders > 1 THEN 1
            ELSE 0
        END) / COUNT(*), 2
    ) AS repeat_purchase_rate

FROM customer_orders;
-- Analysis 4.6: Top Customers by Sales

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_spending,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value

FROM customers AS c

INNER JOIN orders AS o
    ON c.customer_id = o.customer_id

INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_unique_id

ORDER BY total_spending DESC

LIMIT 10;
-- Analysis 4.7: Customer Segmentation

WITH customer_metrics AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.price) AS total_spending
    FROM customers AS c
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    INNER JOIN order_items AS oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),

customer_segments AS (
    SELECT
        *,
        CASE
            WHEN total_orders > 1
                AND total_spending >= 500
                THEN 'VIP Customers'

            WHEN total_orders = 1
                AND total_spending >= 500
                THEN 'High-Value One-Time'

            WHEN total_orders > 1
                THEN 'Regular Customers'

            ELSE 'One-Time Customers'
        END AS customer_segment
    FROM customer_metrics
)

SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM customer_segments),
        2
    ) AS customer_percentage,
    ROUND(SUM(total_spending), 2) AS total_sales,
    ROUND(AVG(total_spending), 2) AS avg_customer_spending
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_sales DESC;
