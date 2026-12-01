CREATE OR REPLACE PROCEDURE REGISTER_TRANSACTION (
    p_branch_id    IN NUMBER,
    p_customer_id  IN NUMBER,
    p_type         IN VARCHAR2,
    p_amount       IN NUMBER
) AS
    v_type      Transactions.TransactionType%TYPE;
    v_limit     Customers.DailyLimit%TYPE;
    v_branches  NUMBER;
    v_used      NUMBER;
BEGIN
    v_type := UPPER(TRIM(p_type));

    IF v_type IS NULL OR v_type NOT IN ('DEPOSIT', 'WITHDRAWAL', 'TRANSFER') THEN
        RAISE_APPLICATION_ERROR(-20004,
            'Invalid transaction type. Allowed: DEPOSIT, WITHDRAWAL, TRANSFER');
    END IF;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        RAISE_APPLICATION_ERROR(-20005, 'Amount must be greater than 0');
    END IF;

    BEGIN
        SELECT DailyLimit INTO v_limit
        FROM Customers
        WHERE CustomerID = p_customer_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20002,
                'Customer not found: ' || p_customer_id);
    END;

    SELECT COUNT(*) INTO v_branches
    FROM Branches
    WHERE BranchID = p_branch_id;

    IF v_branches = 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Branch not found: ' || p_branch_id);
    END IF;

    IF v_type IN ('WITHDRAWAL', 'TRANSFER') THEN
        SELECT NVL(SUM(Amount), 0) INTO v_used
        FROM Transactions
        WHERE CustomerID = p_customer_id
          AND TransactionType IN ('WITHDRAWAL', 'TRANSFER')
          AND TRUNC(TransDate) = TRUNC(SYSDATE);

        IF v_used + p_amount > v_limit THEN
            RAISE_APPLICATION_ERROR(-20001,
                'Daily limit exceeded. Limit=' || v_limit ||
                ', used today=' || v_used || ', requested=' || p_amount);
        END IF;
    END IF;

    INSERT INTO Transactions
        (TransactionID, BranchID, CustomerID, TransDate, Amount, TransactionType)
    VALUES
        (SEQ_TRANS.NEXTVAL, p_branch_id, p_customer_id, SYSDATE, p_amount, v_type);
END;
/
