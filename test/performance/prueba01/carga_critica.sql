SELECT
    s.seller_state,
    s.seller_city,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    COUNT(oi.order_item_id) AS total_items,
    SUM(oi.price) AS total_productos,
    SUM(oi.freight_value) AS total_fletes,
    SUM(oi.price + oi.freight_value) AS total_general
FROM ecommify.order_items oi
JOIN ecommify.orders o
    ON oi.order_id = o.order_id
JOIN ecommify.sellers s
    ON oi.seller_id = s.seller_id
GROUP BY
    s.seller_state,
    s.seller_city
ORDER BY total_general DESC
LIMIT 50;
