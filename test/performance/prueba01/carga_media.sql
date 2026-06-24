SELECT
    pc.product_category_name_english,
    COUNT(oi.order_item_id) AS total_items_vendidos,
    SUM(oi.price) AS total_ventas
FROM ecommify.order_items oi
JOIN ecommify.products p
    ON oi.product_id = p.product_id
LEFT JOIN ecommify.product_categories pc
    ON p.product_category_name = pc.product_category_name
GROUP BY pc.product_category_name_english
ORDER BY total_ventas DESC
LIMIT 20;
