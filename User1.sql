GRANT CREATE SESSION TO USER2;

CREATE SEQUENCE SEQ_BRANCH   START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE SEQ_CUSTOMER START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE SEQ_TRANS    START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE SEQ_LOG      START WITH 1 INCREMENT BY 1;

CREATE TABLE Branches (
    BranchID    NUMBER PRIMARY KEY,
    BranchName  VARCHAR2(50) NOT NULL,
    City        VARCHAR2(50) NOT NULL,
    ServiceFee  NUMBER(10,2) NOT NULL CHECK (ServiceFee >= 0)
);

CREATE TABLE Customers (
    CustomerID  NUMBER PRIMARY KEY,
    Name        VARCHAR2(80) NOT NULL,
    Phone       VARCHAR2(20) NOT NULL UNIQUE
        CHECK (REGEXP_LIKE(Phone, '^[0-9]{11}$')),
    DailyLimit  NUMBER(10,2) NOT NULL CHECK (DailyLimit > 0)
);

CREATE TABLE Transactions (
    TransactionID    NUMBER PRIMARY KEY,
    BranchID         NUMBER NOT NULL REFERENCES Branches(BranchID),
    CustomerID       NUMBER NOT NULL REFERENCES Customers(CustomerID),
    TransDate        DATE NOT NULL,
    Amount           NUMBER(10,2) NOT NULL CHECK (Amount > 0),
    TransactionType  VARCHAR2(20) NOT NULL
        CHECK (TransactionType IN ('DEPOSIT','WITHDRAWAL','TRANSFER'))
);

CREATE TABLE Transactions_LOG (
    LogID          NUMBER PRIMARY KEY,
    TransactionID  NUMBER,
    ActionType     VARCHAR2(10) CHECK (ActionType IN ('INSERT','UPDATE')),
    ActionTime     TIMESTAMP DEFAULT SYSTIMESTAMP
);

INSERT INTO Branches (BranchID, BranchName, City, ServiceFee)
VALUES (SEQ_BRANCH.NEXTVAL, 'Cairo Main', 'Cairo', 25.00);
INSERT INTO Branches (BranchID, BranchName, City, ServiceFee)
VALUES (SEQ_BRANCH.NEXTVAL, 'Nasr City', 'Cairo', 20.00);
INSERT INTO Branches (BranchID, BranchName, City, ServiceFee)
VALUES (SEQ_BRANCH.NEXTVAL, 'Giza Branch', 'Giza', 15.00);
INSERT INTO Branches (BranchID, BranchName, City, ServiceFee)
VALUES (SEQ_BRANCH.NEXTVAL, 'Alex Corniche', 'Alexandria', 30.00);
INSERT INTO Branches (BranchID, BranchName, City, ServiceFee)
VALUES (SEQ_BRANCH.NEXTVAL, 'Mansoura', 'Mansoura', 10.00);

INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit)
VALUES (SEQ_CUSTOMER.NEXTVAL, 'Ahmed Ali', '01011111111', 5000);
INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit)
VALUES (SEQ_CUSTOMER.NEXTVAL, 'Sara Hassan', '01022222222', 50000);
INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit)
VALUES (SEQ_CUSTOMER.NEXTVAL, 'Omar Khaled', '01033333333', 20000);
INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit)
VALUES (SEQ_CUSTOMER.NEXTVAL, 'Mona Samir', '01044444444', 10000);
INSERT INTO Customers (CustomerID, Name, Phone, DailyLimit)
VALUES (SEQ_CUSTOMER.NEXTVAL, 'Youssef Adel', '01055555555', 30000);

INSERT INTO Transactions
    (TransactionID, BranchID, CustomerID, TransDate, Amount, TransactionType)
VALUES
    (SEQ_TRANS.NEXTVAL, 1, 1, TRUNC(SYSDATE) - 1, 4000, 'WITHDRAWAL');

COMMIT;
