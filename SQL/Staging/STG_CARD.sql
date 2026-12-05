CREATE TABLE stg_card (
    card_id   VARCHAR2(20),
    disp_id   VARCHAR2(20),
    card_type VARCHAR2(20),
    issued    VARCHAR2(20),
    load_ts   TIMESTAMP DEFAULT systimestamp
);