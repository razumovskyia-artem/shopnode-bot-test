-- Останні 5 замовлень (за contact_id)
SELECT order_id, status, eta, updated_at
FROM orders_cache
WHERE contact_id = :contact_id
ORDER BY updated_at DESC
LIMIT 5;

-- Середній NPS за 30 днів
SELECT AVG(score)::numeric(4,2) AS avg_nps_30d
FROM nps_responses
WHERE created_at >= (now() - INTERVAL '30 days');
