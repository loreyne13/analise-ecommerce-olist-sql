USE olist_analytics;

-- 1. Quais categorias têm mais pedidos e maior faturamento?
SELECT 
    p.product_category_name AS categoria,
    COUNT(oi.order_id) AS total_itens_vendidos,
    SUM(oi.price) AS faturamento_total
FROM order_items oi
INNER JOIN orders o ON oi.order_id = o.order_id
INNER JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY p.product_category_name
ORDER BY faturamento_total DESC
LIMIT 10;


-- 2. Quais estados compram mais e pagam mais caro no frete?
SELECT 
    c.customer_state AS estado,
    COUNT(o.order_id) AS total_itens,
    SUM(oi.price) AS faturamento_produtos,
    AVG(oi.freight_value) AS media_frete
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_itens DESC
LIMIT 10;


-- 3. Quais são as formas de pagamento mais usadas e seus valores médios?
SELECT 
    payment_type AS forma_pagamento,
    COUNT(order_id) AS total_pagamentos,
    AVG(payment_value) AS ticket_medio,
    SUM(payment_value) AS volume_total
FROM order_payments
GROUP BY payment_type
ORDER BY total_pagamentos DESC;


-- 4. Como está a satisfação geral dos clientes (notas de 1 a 5)?
SELECT 
    review_score AS nota_avaliacao,
    COUNT(review_id) AS total_avaliacoes
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;


-- 5. Qual é o status geral dos pedidos na base (entregues, cancelados, enviados)?
SELECT 
    order_status AS status_pedido,
    COUNT(order_id) AS total_pedidos
FROM orders
GROUP BY order_status
ORDER BY total_pedidos DESC;
