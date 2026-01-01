----STEP 4: TRANSACTIONS (CORE OF BANKING)
4.1 Transaction Table (Theory)

----
Every money movement is recorded.

CREATE TABLE bank_transaction (
  txn_id NUMBER PRIMARY KEY,
  account_no NUMBER REFERENCES bank_account(account_no),
  txn_type VARCHAR2(20), -- DEPOSIT, WITHDRAWAL, TRANSFER
  amount NUMBER,
  txn_date DATE,
  reference_no VARCHAR2(30)
);


? No transaction is deleted
? Audit-ready
-------insert table -----
INSERT INTO bank_transaction
VALUES (1, 500001, 'DEPOSIT', 10000, DATE '2024-01-05', 'CASH');

INSERT INTO bank_transaction
VALUES (2, 500001, 'WITHDRAWAL', 5000, DATE '2024-01-10', 'ATM');

INSERT INTO bank_transaction
VALUES (3, 500002, 'DEPOSIT', 20000, DATE '2024-01-08', 'CASH');

INSERT INTO bank_transaction
VALUES (4, 500002, 'TRANSFER', 8000, DATE '2024-01-12', 'NEFT');

INSERT INTO bank_transaction
VALUES (5, 500003, 'DEPOSIT', 50000, DATE '2024-01-06', 'CHEQUE');

COMMIT;

select * from bank_transaction;


