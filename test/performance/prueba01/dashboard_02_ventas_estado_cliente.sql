SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_pedidos,
    COUNT(DISTINCT c.customer_id) AS total_clientes,
    SUM(op.payment_value) AS total_pagado,
    AVG(op.payment_value) AS ticket_promedio
FROM ecommify.customers c
JOIN ecommify.orders o
    ON c.customer_id = o.customer_id
JOIN ecommify.order_payments op
    ON o.order_id = op.order_id
GROUP BY c.customer_state
ORDER BY total_pagado DESC;
