/* ============================================================
   AML TRANSACTION MONITORING & INVESTIGATION PROJECT
   MySQL | SQL | Power BI | DAX

   Portfolio assumptions:
   - High-value threshold: >= 10,000
   - Structuring-like range: >= 8,500 and < 10,000
   - Selected geographic-risk examples: Nigeria, Russia,
     Cayman Islands
   These rules are illustrative and are not universal
   regulatory thresholds or proof of suspicious activity.
   ============================================================ */


/* QUERY 1 — OVERALL TRANSACTION KPIs */
SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_transactions_value,
    ROUND(AVG(amount), 2) AS average_transaction_value,
    ROUND(MAX(amount), 2) AS maximum_transaction,
    ROUND(MIN(amount), 2) AS minimum_transaction
FROM transactions;


/* QUERY 2 — TRANSACTION TYPE ANALYSIS */
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_transactions_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
GROUP BY transaction_type
ORDER BY total_transactions_value DESC;


/* QUERY 3 — MONTHLY TRANSACTION TREND */
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_transactions_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
GROUP BY transaction_month
ORDER BY transaction_month;


/* QUERY 4 — TOP 10 CUSTOMERS BY TRANSACTION VALUE */
SELECT
    c.customer_id,
    c.customer_risk,
    c.customer_type,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(t.amount), 2) AS total_transactions_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
GROUP BY
    c.customer_id,
    c.customer_risk,
    c.customer_type
ORDER BY total_transactions_value DESC
LIMIT 10;


/* QUERY 5 — HIGH-VALUE TRANSACTIONS */
SELECT
    c.customer_id,
    c.customer_risk,
    c.customer_type,
    c.country,
    t.transaction_id,
    t.transaction_type,
    t.transaction_date,
    t.amount
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
WHERE t.amount >= 10000
ORDER BY t.amount DESC;


/* QUERY 6 — STRUCTURING-LIKE TRANSACTIONS */
SELECT
    c.customer_id,
    c.customer_risk,
    c.customer_type,
    t.transaction_id,
    t.transaction_type,
    t.transaction_date,
    t.amount
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
WHERE t.amount >= 8500
  AND t.amount < 10000
ORDER BY t.amount DESC;


/* QUERY 7 — SELECTED RISK-COUNTRY ANALYSIS */
SELECT
    counterparty_country,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_transactions_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
WHERE counterparty_country IN (
    'Nigeria',
    'Russia',
    'Cayman Islands'
)
GROUP BY counterparty_country
ORDER BY total_transactions_value DESC;


/* QUERY 8 — CUSTOMER MONITORING INDICATORS */
SELECT
    c.customer_id,
    c.customer_risk,
    c.customer_type,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(t.amount), 2) AS total_transactions_value,

    SUM(CASE
        WHEN t.amount >= 10000 THEN 1
        ELSE 0
    END) AS high_value_count,

    SUM(CASE
        WHEN t.amount >= 8500 AND t.amount < 10000 THEN 1
        ELSE 0
    END) AS structuring_count,

    SUM(CASE
        WHEN t.counterparty_country IN (
            'Nigeria', 'Russia', 'Cayman Islands'
        ) THEN 1
        ELSE 0
    END) AS high_risk_country_count

FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
GROUP BY
    c.customer_id,
    c.customer_risk,
    c.customer_type
HAVING
       high_value_count > 0
    OR structuring_count > 0
    OR high_risk_country_count > 0
ORDER BY
    (high_value_count + structuring_count + high_risk_country_count) DESC;


/* QUERY 9 — INVESTIGATION PRIORITY SCORE */
SELECT
    c.customer_id,
    c.customer_type,
    c.country,
    c.customer_risk,
    c.pep_status,

    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,

    SUM(CASE
        WHEN t.amount >= 10000 THEN 1
        ELSE 0
    END) AS high_value_count,

    SUM(CASE
        WHEN t.amount >= 8500 AND t.amount < 10000 THEN 1
        ELSE 0
    END) AS structuring_count,

    SUM(CASE
        WHEN t.counterparty_country IN (
            'Nigeria', 'Russia', 'Cayman Islands'
        ) THEN 1
        ELSE 0
    END) AS high_risk_country_count,

    (
        CASE
            WHEN LOWER(c.customer_risk) = 'high' THEN 3
            WHEN LOWER(c.customer_risk) = 'medium' THEN 2
            ELSE 1
        END
        +
        CASE
            WHEN LOWER(c.pep_status) = 'yes' THEN 2
            ELSE 0
        END
        +
        SUM(CASE WHEN t.amount >= 10000 THEN 1 ELSE 0 END)
        +
        SUM(CASE
            WHEN t.amount >= 8500 AND t.amount < 10000 THEN 1
            ELSE 0
        END)
        +
        SUM(CASE
            WHEN t.counterparty_country IN (
                'Nigeria', 'Russia', 'Cayman Islands'
            ) THEN 1
            ELSE 0
        END)
    ) AS investigation_priority_score

FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
GROUP BY
    c.customer_id,
    c.customer_type,
    c.country,
    c.customer_risk,
    c.pep_status
ORDER BY investigation_priority_score DESC;
