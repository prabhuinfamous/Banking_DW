CREATE TABLE stg_loan (
    loan_id    VARCHAR2(20),
    account_id VARCHAR2(20),
    open_date  VARCHAR2(20),
    amount     VARCHAR2(20),
    duration   VARCHAR2(20),
    payments   VARCHAR2(20),
    status     VARCHAR2(20),
    load_ts    TIMESTAMP DEFAULT systimestamp
);