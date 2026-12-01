UPDATE USER1.Transactions SET Amount = Amount + 200 WHERE TransactionID = 1;

COMMIT;
SELECT TransactionID, Amount FROM USER1.Transactions WHERE TransactionID = 1;
