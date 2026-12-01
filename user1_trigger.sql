CREATE OR REPLACE TRIGGER trg_transactions_log
AFTER INSERT OR UPDATE ON Transactions
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO Transactions_LOG (LogID, TransactionID, ActionType)
        VALUES (SEQ_LOG.NEXTVAL, :NEW.TransactionID, 'INSERT');
    ELSIF UPDATING THEN
        INSERT INTO Transactions_LOG (LogID, TransactionID, ActionType)
        VALUES (SEQ_LOG.NEXTVAL, :NEW.TransactionID, 'UPDATE');
    END IF;
END;
/
