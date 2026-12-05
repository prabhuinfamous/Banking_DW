CREATE TABLE stg_account (
    account_id  VARCHAR2(20),
    district_id VARCHAR2(20),
    frequency   VARCHAR2(20),
    open_date   VARCHAR2(20),
    load_ts     TIMESTAMP DEFAULT systimestamp
);

