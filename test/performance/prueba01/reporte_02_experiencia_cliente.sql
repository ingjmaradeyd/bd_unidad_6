SELECT
    c.customer_state,
    COALESCE(pc.product_category_name_english, p.product_category_name) AS categoria,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    AVG(orv.review_score) AS calificacion_promedio,
    COUNT(orv.review_id) AS total_reviews,
    SUM(op.payment_value) AS total_pagado
FROM ecommify.customers c
JOIN ecommify.orders o
    ON c.customer_id = o.customer_id
JOIN ecommify.order_items oi
    ON o.order_id = oi.order_id
JOIN ecommify.products p
    ON oi.product_id = p.product_id
LEFT JOIN ecommify.product_categories pc
    ON p.product_category_name = pc.product_category_name
LEFT JOIN ecommify.order_reviews orv
    ON o.order_id = orv.order_id
LEFT JOIN ecommify.order_payments op
    ON o.order_id = op.order_id
GROUP BY
    c.customer_state,
    categoria
ORDER BY total_pagado DESC
LIMIT 100;
