SELECT
    p.product_category_name,
    COUNT(*) AS total_items,
    SUM(t.price) AS total_ventas,
    SUM(t.freight_value) AS total_fletes
FROM ecommify.test_order_items_scale t
JOIN ecommify.products p
    ON t.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_ventas DESC
LIMIT 20;
