-- Remove COMMIT from withdraw_amount and deposit_amount first!

CREATE OR REPLACE PROCEDURE fund_transfer (
    p_from_ac NUMBER,
    p_to_ac   NUMBER,
    p_amount  NUMBER
) IS
BEGIN
    -- Both must succeed, or both must fail
    withdraw_amount(p_from_ac, p_amount);
    deposit_amount(p_to_ac, p_amount);
    
    COMMIT; -- Only commit at the very end of the full process
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK; -- If anything goes wrong, undo everything
        RAISE_APPLICATION_ERROR(-20002, 'Transfer Failed: ' || SQLERRM);
END;
/