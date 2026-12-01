CREATE OR REPLACE FUNCTION fn_avg_amount_by_city (p_city VARCHAR2)
RETURN NUMBER AS
    v_avg NUMBER;
BEGIN
    SELECT NVL(AVG(t.Amount), 0) INTO v_avg
    FROM Transactions t
    JOIN Branches b ON b.BranchID = t.BranchID
    WHERE b.City = p_city;
    RETURN v_avg;
END;
/

CREATE OR REPLACE FUNCTION fn_total_by_customer (p_customer_id NUMBER)
RETURN NUMBER AS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(Amount), 0) INTO v_total
    FROM Transactions
    WHERE CustomerID = p_customer_id;
    RETURN v_total;
END;
/

CREATE OR REPLACE FUNCTION fn_top_customer
RETURN VARCHAR2 AS
    v_name Customers.Name%TYPE;
BEGIN
    SELECT Name INTO v_name
    FROM (
        SELECT c.Name
        FROM Customers c
        JOIN Transactions t ON t.CustomerID = c.CustomerID
        GROUP BY c.CustomerID, c.Name
        ORDER BY SUM(t.Amount) DESC, c.CustomerID ASC
    )
    WHERE ROWNUM = 1;
    RETURN v_name;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'No transactions';
END;
/