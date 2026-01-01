----Account Type Master (Theory)

---Defines rules for each account type.

CREATE TABLE account_type_master (
  account_type_id NUMBER PRIMARY KEY,
  account_type VARCHAR2(20), -- SAVINGS, CURRENT, LOAN
  min_balance NUMBER,
  interest_rate NUMBER(5,2)
);
-------insert table ---
INSERT INTO account_type_master VALUES (1, 'SAVINGS', 1000, 4.00);
INSERT INTO account_type_master VALUES (2, 'CURRENT', 0, 0.00);
INSERT INTO account_type_master VALUES (3, 'LOAN', 0, 10.50);

COMMIT;

SELECT * FROM account_type_master;
