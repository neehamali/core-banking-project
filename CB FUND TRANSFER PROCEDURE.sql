--FUND TRANSFER (IMPORTANT INTERVIEW PART)

Debit from source account

Credit to destination account

Must be atomic transaction

CREATE OR REPLACE PROCEDURE fund_transfer (
  p_from_ac NUMBER,
  p_to_ac NUMBER,
  p_amount NUMBER
) IS
BEGIN
  withdraw_amount(p_from_ac, p_amount);
  deposit_amount(p_to_ac, p_amount);
END;
/
