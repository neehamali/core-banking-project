---Customer Master (Theory)

---Stores KYC & personal details.

CREATE TABLE bank_customer (
  customer_id NUMBER PRIMARY KEY,
  full_name VARCHAR2(100),
  dob DATE,
  pan_no VARCHAR2(10),
  aadhaar_no VARCHAR2(12),
  mobile_no VARCHAR2(15),
  address VARCHAR2(200)
);

---insert table ----
INSERT INTO bank_customer
VALUES (1001, 'Ravi Kumar', DATE '1990-05-10',
        'ABCDE1234F', '123412341234', '9876543210', 'Chennai');

INSERT INTO bank_customer
VALUES (1002, 'Sneha Sharma', DATE '1995-09-15',
        'PQRSX5678L', '567856785678', '9123456780', 'Bangalore');

INSERT INTO bank_customer
VALUES (1003, 'Amit Verma', DATE '1988-03-25',
        'LMNOP9988Q', '998899889988', '9001122334', 'Hyderabad');

COMMIT;

select * from bank_customer;
