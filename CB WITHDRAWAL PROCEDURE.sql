-----Withdrawal Procedure (With Balance Check)
CREATE OR REPLACE PROCEDURE withdraw_amount (
  p_account_no NUMBER,
  p_amount NUMBER
) IS
  v_balance NUMBER;
BEGIN
  SELECT balance INTO v_balance
  FROM bank_account
  WHERE account_no = p_account_no;

  IF v_balance < p_amount THEN
    RAISE_APPLICATION_ERROR(-20001, 'Insufficient Balance');
  END IF;

  UPDATE bank_account
  SET balance = balance - p_amount
  WHERE account_no = p_account_no;

  INSERT INTO bank_transaction
  VALUES (txn_seq.NEXTVAL, p_account_no, 'WITHDRAWAL',
          p_amount, SYSDATE, 'CASH');

  COMMIT;
END;
/