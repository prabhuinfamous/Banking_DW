CREATE TABLE stg_client (
    client_id    VARCHAR2(20),
    birth_number VARCHAR2(20),
    district_id  VARCHAR2(20),
    load_ts      TIMESTAMP DEFAULT systimestamp
);