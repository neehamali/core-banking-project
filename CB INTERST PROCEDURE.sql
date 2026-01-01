----INTEREST CALCULATION
---- Interest Posting Procedure 
CREATE OR REPLACE PROCEDURE apply_interest IS
BEGIN
  UPDATE bank_account a
  SET balance = balance + 
    (balance * (SELECT interest_rate
                FROM account_type_master atm
                WHERE atm.account_type_id = a.account_type_id) / 100)
  WHERE account_type_id IN
    (SELECT account_type_id FROM account_type_master
     WHERE account_type = 'SAVINGS');

  COMMIT;
END;
/
