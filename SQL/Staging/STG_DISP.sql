CREATE TABLE stg_disp (
    disp_id    VARCHAR2(20),
    client_id  VARCHAR2(20),
    account_id VARCHAR2(20),
    disp_type  VARCHAR2(20),
    load_ts    TIMESTAMP DEFAULT systimestamp
);