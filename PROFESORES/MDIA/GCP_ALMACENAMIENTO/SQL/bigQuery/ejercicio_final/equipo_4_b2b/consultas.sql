-- Sustituye PROJECT_ID por el ID del proyecto y ejecuta cada consulta por separado en EU.

-- ¿Quién hizo más pedidos en 2025, los restaurantes o las grandes empresas (customer_type en orders)?
-- ¿En qué grupo es mayor el importe neto medio por pedido (net_cents en céntimos)?
-- Una sola consulta responde a las dos preguntas: pedidos e importe neto medio por grupo.
SELECT customer_type,
       COUNT(*) AS pedidos,
       ROUND(AVG(net_cents) / 100.0, 2) AS importe_neto_medio_eur
FROM `edem-115.terra_taronja_raw.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  AND customer_type IN ('restaurante', 'gran_empresa')
GROUP BY customer_type
ORDER BY pedidos DESC, customer_type;

-- ¿A qué grupo ofreceríais primero una prueba de venta a negocios y por qué?
-- Respuesta: se decide con las cifras de las consultas anteriores y la siguiente.
-- Restaurantes: más pedidos. Grandes empresas: cesta más grande, pero revisar su coste de atención.

-- ¿Qué os falta saber antes de decidir?
-- Respuesta: coste de captación y soporte dedicado, descuentos, frecuencia de compra por cliente
-- y costes fijos del canal.

-- ¿Cuánto le cuesta de media a la tienda atender un pedido de cada grupo (service_cost_cents)?
-- ¿Qué segmento deja más contribución por cada euro de venta neta?
-- Una sola consulta responde a las dos preguntas: coste de servicio por pedido y contribución sobre ventas netas.
SELECT customer_type,
       ROUND(AVG(service_cost_cents) / 100.0, 2) AS servicio_medio_eur,
       ROUND(100.0 * SUM(contribution_cents) / NULLIF(SUM(net_cents), 0), 1) AS contribucion_pct
FROM `PROJECT_ID.terra_taronja_raw.orders`
WHERE order_date >= DATE '2025-01-01' AND order_date < DATE '2026-01-01'
  AND customer_type IN ('restaurante', 'gran_empresa')
GROUP BY customer_type
ORDER BY contribucion_pct DESC;
