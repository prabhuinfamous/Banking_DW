CREATE TABLE stg_trans (
    trans_id   VARCHAR2(20),
    account_id VARCHAR2(20),
    open_date  VARCHAR2(20),
    trans_type VARCHAR2(20),
    operation  VARCHAR2(20),
    amount     VARCHAR2(20),
    balance    VARCHAR2(20),
    k_symbol   VARCHAR2(20),
    bank       VARCHAR2(20),
    account    VARCHAR2(20),
    load_ts    TIMESTAMP DEFAULT systimestamp
);