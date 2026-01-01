---LOAN MANAGEMENT
---8.1 Loan Table

CREATE TABLE loan_account (
  loan_id NUMBER PRIMARY KEY,
  customer_id NUMBER,
  loan_amount NUMBER,
  interest_rate NUMBER,
  tenure_months NUMBER,
  outstanding_amount NUMBER,
  start_date DATE
);


---insert table----
INSERT INTO loan_account
VALUES (9001, 1001, 500000, 10.50, 60, 450000, DATE '2023-01-01');

INSERT INTO loan_account
VALUES (9002, 1002, 300000, 11.00, 36, 250000, DATE '2023-06-15');

COMMIT;
