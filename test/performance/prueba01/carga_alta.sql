SELECT
    c.customer_state,
    o.order_status,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    SUM(op.payment_value) AS valor_total_pagado
FROM ecommify.orders o
JOIN ecommify.customers c
    ON o.customer_id = c.customer_id
JOIN ecommify.order_payments op
    ON o.order_id = op.order_id
GROUP BY
    c.customer_state,
    o.order_status
ORDER BY valor_total_pagado DESC
LIMIT 30;
