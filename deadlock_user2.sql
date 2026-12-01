UPDATE USER1.Branches SET ServiceFee = ServiceFee + 1 WHERE BranchID = 1;

UPDATE USER1.Transactions SET Amount = Amount + 1 WHERE TransactionID = 1;


ROLLBACK;