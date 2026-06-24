SELECT
    c.customer_state,
    s.seller_state,
    COALESCE(pc.product_category_name_english, p.product_category_name) AS categoria,
    op.payment_type,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    COUNT(oi.order_item_id) AS total_items,
    SUM(oi.price) AS ventas_productos,
    SUM(oi.freight_value) AS total_fletes,
    SUM(op.payment_value) AS total_pagado,
    AVG(orv.review_score) AS review_promedio
FROM ecommify.orders o
JOIN ecommify.customers c
    ON o.customer_id = c.customer_id
JOIN ecommify.order_items oi
    ON o.order_id = oi.order_id
JOIN ecommify.sellers s
    ON oi.seller_id = s.seller_id
JOIN ecommify.products p
    ON oi.product_id = p.product_id
LEFT JOIN ecommify.product_categories pc
    ON p.product_category_name = pc.product_category_name
LEFT JOIN ecommify.order_payments op
    ON o.order_id = op.order_id
LEFT JOIN ecommify.order_reviews orv
    ON o.order_id = orv.order_id
GROUP BY
    c.customer_state,
    s.seller_state,
    categoria,
    op.payment_type
ORDER BY total_pagado DESC
LIMIT 100;
