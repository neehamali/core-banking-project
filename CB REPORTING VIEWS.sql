----REPORTING (Views & MViews)
--- Account Balance Report

CREATE VIEW v_account_balance AS
SELECT a.account_no,
       c.full_name,
       a.balance
FROM bank_account a
JOIN bank_customer c ON a.customer_id = c.customer_id;


---- Daily Transaction Summary (Materialized View)
CREATE MATERIALIZED VIEW mv_daily_txn
REFRESH FAST ON DEMAND
AS
SELECT txn_date,
       COUNT(*) total_txns,
       SUM(amount) total_amount
FROM bank_transaction
GROUP BY txn_date;
