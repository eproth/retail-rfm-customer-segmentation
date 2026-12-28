-- Analysis

-- RFM metrics
CREATE OR REPLACE VIEW rfm_metrics AS
SELECT customerId, 
		DATEDIFF (
			(SELECT MAX(invoiceDate) FROM retail_clean) + INTERVAL 1 DAY,
            MAX(invoiceDate)
		) AS recency,
        COUNT( DISTINCT invoice) AS frequency,
        ROUND( SUM(quantity * price), 2) AS monetary
FROM retail_clean
GROUP BY customerId;

-- check the result
SELECT *
FROM rfm_metrics
LIMIT 10;

-- rfm scores(5 = best)
CREATE OR REPLACE VIEW rfm_scores AS
SELECT *,
       NTILE(5) OVER (ORDER BY recency DESC, customerId) AS r_score,
       NTILE(5) OVER (ORDER BY frequency, customerId) AS f_score,
       NTILE(5) OVER (ORDER BY monetary, customerId) AS m_score
FROM rfm_metrics;

-- check the result
SELECT *
FROM rfm_scores
ORDER BY r_score DESC, f_score DESC, m_score DESC;


-- Segmentation
CREATE OR REPLACE VIEW rfm_segments AS
SELECT *,
       CASE
         WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
         WHEN r_score <= 2 AND (f_score >= 4 OR m_score >= 4) THEN 'At Risk'
         WHEN f_score >= 4 THEN 'Loyal'
         WHEN r_score >= 4 THEN 'Potential'
         WHEN r_score <= 2 THEN 'Lost'
         ELSE 'Needs Attention'
       END AS segment
FROM rfm_scores;

-- check the result
SELECT *
FROM rfm_segments;