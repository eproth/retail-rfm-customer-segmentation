-- ===== RFM AND SEGMENT ANALYSIS =====

-- Highest value customer: customers who brought us high revenue
SELECT customerId, segment, monetary, frequency, recency
FROM rfm_segments
ORDER BY monetary DESC
LIMIT 20;

-- Revenue by segment
SELECT segment,
	COUNT(*) AS total_customer,
	ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS customer_pct,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(100 * SUM(monetary) / SUM(SUM(monetary)) OVER (), 1) AS revenue_pct
FROM rfm_segments
GROUP BY segment
ORDER BY total_revenue DESC;

-- Valuable customer at risk
SELECT customerId, monetary, frequency, recency
FROM rfm_segments
WHERE segment = 'At Risk'
ORDER BY monetary DESC;