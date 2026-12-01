UPDATE Transactions SET Amount = Amount + 1 WHERE TransactionID = 1;

UPDATE Branches SET ServiceFee = ServiceFee + 1 WHERE BranchID = 1;

ROLLBACK;


