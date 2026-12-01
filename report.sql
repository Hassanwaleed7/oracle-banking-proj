SET SERVEROUTPUT ON

DECLARE
    v_label VARCHAR2(10);
BEGIN
    FOR rec IN (
        SELECT c.Name            AS CustomerName,
               b.BranchName      AS BranchName,
               b.City            AS City,
               t.TransDate       AS TransDate,
               t.TransactionType AS TransType,
               t.Amount          AS Amount
        FROM Transactions t
        JOIN Customers c ON c.CustomerID = t.CustomerID
        JOIN Branches  b ON b.BranchID   = t.BranchID
        ORDER BY t.TransactionID
    ) LOOP
        IF rec.TransType = 'DEPOSIT' THEN
            v_label := 'Credit';
        ELSIF rec.TransType = 'WITHDRAWAL' THEN
            v_label := 'Debit';
        ELSIF rec.TransType = 'TRANSFER' THEN
            v_label := 'Transfer';
        ELSE
            v_label := 'Unknown';
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            rec.CustomerName || ' | ' || rec.BranchName || ' | ' ||
            rec.City || ' | ' || TO_CHAR(rec.TransDate, 'YYYY-MM-DD HH24:MI') ||
            ' | ' || rec.TransType || ' | ' ||
            TO_CHAR(rec.Amount, 'FM999999990.00') || ' | ' || v_label
        );
    END LOOP;
END;
/
