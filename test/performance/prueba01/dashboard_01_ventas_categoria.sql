SELECT
    COALESCE(pc.product_category_name_english, p.product_category_name) AS categoria,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    COUNT(oi.order_item_id) AS total_items_vendidos,
    SUM(oi.price) AS ventas_productos,
    SUM(oi.freight_value) AS valor_fletes,
    SUM(oi.price + oi.freight_value) AS valor_total
FROM ecommify.orders o
JOIN ecommify.order_items oi
    ON o.order_id = oi.order_id
JOIN ecommify.products p
    ON oi.product_id = p.product_id
LEFT JOIN ecommify.product_categories pc
    ON p.product_category_name = pc.product_category_name
GROUP BY categoria
ORDER BY valor_total DESC
LIMIT 20;
