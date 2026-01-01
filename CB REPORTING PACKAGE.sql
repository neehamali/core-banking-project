----- REPORTING PACKAGE
CREATE OR REPLACE PACKAGE bank_report_pkg AS
  PROCEDURE customer_statement(p_account_no NUMBER);
  PROCEDURE daily_transactions(p_date DATE);
END;
/

