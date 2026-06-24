SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    COUNT(oi.order_item_id) AS total_items,
    SUM(oi.price) AS total_productos,
    SUM(oi.freight_value) AS total_fletes,
    SUM(oi.price + oi.freight_value) AS total_facturado,
    AVG(oi.price) AS precio_promedio_item
FROM ecommify.sellers s
JOIN ecommify.order_items oi
    ON s.seller_id = oi.seller_id
JOIN ecommify.orders o
    ON oi.order_id = o.order_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_facturado DESC
LIMIT 50;
