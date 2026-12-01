CREATE OR REPLACE VIEW V_Transactions_DETAILS AS
SELECT t.TransactionID,
       c.Name            AS CustomerName,
       b.BranchName,
       b.City,
       t.TransDate,
       t.TransactionType,
       t.Amount
FROM Transactions t
JOIN Customers c ON c.CustomerID = t.CustomerID
JOIN Branches  b ON b.BranchID   = t.BranchID;

CREATE OR REPLACE VIEW V_Transactions_SUMMARY AS
SELECT TransactionType,
       COUNT(*)    AS TransactionCount,
       SUM(Amount) AS TotalAmount
FROM Transactions
GROUP BY TransactionType;
