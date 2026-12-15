CREATE TABLE stg_account (
    account_id  VARCHAR2(20),
    district_id VARCHAR2(20),
    frequency   VARCHAR2(20),
    open_date   VARCHAR2(20),
    load_ts     TIMESTAMP DEFAULT systimestamp
);

CREATE TABLE stg_order (
    order_id   VARCHAR2(20),
    account_id VARCHAR2(20),
    bank_to    VARCHAR2(20),
    account_to VARCHAR2(20),
    amount     VARCHAR2(20),
    k_symbol   VARCHAR2(20),
    load_ts    TIMESTAMP DEFAULT systimestamp
);

CREATE TABLE stg_card (
    card_id   VARCHAR2(20),
    disp_id   VARCHAR2(20),
    card_type VARCHAR2(20),
    issued    VARCHAR2(20),
    load_ts   TIMESTAMP DEFAULT systimestamp
);

CREATE TABLE stg_client (
    client_id    VARCHAR2(20),
    birth_number VARCHAR2(20),
    district_id  VARCHAR2(20),
    load_ts      TIMESTAMP DEFAULT systimestamp
);

CREATE TABLE stg_disp (
    disp_id    VARCHAR2(20),
    client_id  VARCHAR2(20),
    account_id VARCHAR2(20),
    disp_type  VARCHAR2(20),
    load_ts    TIMESTAMP DEFAULT systimestamp
);

CREATE TABLE stg_district (
    a1      VARCHAR2(20),
    a2      VARCHAR2(20),
    a3      VARCHAR2(20),
    a4      VARCHAR2(20),
    a5      VARCHAR2(20),
    a6      VARCHAR2(20),
    a7      VARCHAR2(20),
    a8      VARCHAR2(20),
    a9      VARCHAR2(20),
    a10     VARCHAR2(20),
    a11     VARCHAR2(20),
    a12     VARCHAR2(20),
    a13     VARCHAR2(20),
    a14     VARCHAR2(20),
    a15     VARCHAR2(20),
    a16     VARCHAR2(20),
    load_ts TIMESTAMP DEFAULT systimestamp
);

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