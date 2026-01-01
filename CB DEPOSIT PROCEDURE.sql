STEP 5: DEPOSIT & WITHDRAWAL LOGIC
5.1 Deposit Procedure

CREATE OR REPLACE PROCEDURE deposit_amount (
  p_account_no NUMBER,
  p_amount NUMBER
) IS
BEGIN
  UPDATE bank_account
  SET balance = balance + p_amount
  WHERE account_no = p_account_no;

  INSERT INTO bank_transaction
  VALUES (txn_seq.NEXTVAL, p_account_no, 'DEPOSIT',
          p_amount, SYSDATE, 'CASH');

  COMMIT;
END;
/