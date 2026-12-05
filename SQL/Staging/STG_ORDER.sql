CREATE TABLE stg_order (
    order_id   VARCHAR2(20),
    account_id VARCHAR2(20),
    bank_to    VARCHAR2(20),
    account_to VARCHAR2(20),
    amount     VARCHAR2(20),
    k_symbol   VARCHAR2(20),
    load_ts    TIMESTAMP DEFAULT systimestamp
);