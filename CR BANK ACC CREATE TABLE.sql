-----STEP 3: ACCOUNT MANAGEMENT
----3.1 Account Table (Theory)

---Each customer can have multiple accounts.
drop table bank_account;
CREATE TABLE bank_account (
  account_no NUMBER PRIMARY KEY,
  customer_id NUMBER REFERENCES bank_customer(customer_id),
  branch_id NUMBER REFERENCES bank_branch(branch_id),
  account_type_id NUMBER REFERENCES account_type_master(account_type_id),
  balance NUMBER,
  status VARCHAR2(20),
  opened_date DATE
);


----insert table -----
INSERT INTO bank_account
VALUES (500001, 1001, 1, 1, 25000, 'ACTIVE', DATE '2024-01-01');

INSERT INTO bank_account
VALUES (500002, 1002, 2, 1, 40000, 'ACTIVE', DATE '2024-01-05');

INSERT INTO bank_account
VALUES (500003, 1003, 3, 2, 150000, 'ACTIVE', DATE '2024-01-10');

COMMIT;

select * from bank_account;