CREATE TABLE core_account (
    account_id  NUMBER(10) NOT NULL,
    district_id NUMBER(5) NOT NULL,
    frequency   VARCHAR2(20) NOT NULL,
    open_date   DATE NOT NULL,
    job_id      NUMBER NOT NULL,
    load_ts     TIMESTAMP DEFAULT systimestamp NOT NULL,
    CONSTRAINT pk_core_acc PRIMARY KEY ( account_id ),
    CONSTRAINT ck_core_freq
        CHECK ( frequency IN ( 'POPLATEK MESICNE', 'POPLATEK TYDNE', 'POPLATEK PO OBRATU' ) )
);

CREATE TABLE core_district (
    district_id            NUMBER(5) NOT NULL,
    district_name          VARCHAR2(50) NOT NULL,
    region                 VARCHAR2(50) NOT NULL,
    population             NUMBER(10) NOT NULL,
    munic_lt_500_cnt       NUMBER(5) NOT NULL,
    munic_500_1999_cnt     NUMBER(5) NOT NULL,
    munic_2000_9999_cnt    NUMBER(5) NOT NULL,
    munic_ge_10000_cnt     NUMBER(5) NOT NULL,
    city_cnt               NUMBER(5) NOT NULL,
    urban_ratio_pct        NUMBER(5, 1) NOT NULL,
    avg_salary             NUMBER(10) NOT NULL,
    unemp_rate_1995_pct    NUMBER(5, 2),
    unemp_rate_1996_pct    NUMBER(5, 2) NOT NULL,
    entrepreneurs_per_1000 NUMBER(5) NOT NULL,
    crime_1995_cnt         NUMBER(10),
    crime_1996_cnt         NUMBER(10) NOT NULL,
    job_id                 NUMBER NOT NULL,
    load_ts                TIMESTAMP DEFAULT systimestamp NOT NULL,
    CONSTRAINT pk_core_dist PRIMARY KEY ( district_id ),
    CONSTRAINT uk_core_dist UNIQUE ( district_name ),
    CONSTRAINT ck_core_dist_cnts
        CHECK ( population >= 0
                AND munic_lt_500_cnt >= 0
                AND munic_500_1999_cnt >= 0
                AND munic_2000_9999_cnt >= 0
                AND munic_ge_10000_cnt >= 0
                AND city_cnt >= 0
                AND entrepreneurs_per_1000 >= 0
                AND crime_1995_cnt >= 0
                AND crime_1996_cnt >= 0 ),
    CONSTRAINT ck_core_dist_pct
        CHECK ( urban_ratio_pct BETWEEN 0 AND 100
                AND unemp_rate_1995_pct BETWEEN 0 AND 100
                AND unemp_rate_1996_pct BETWEEN 0 AND 100 ),
    CONSTRAINT ck_core_dist_salary CHECK ( avg_salary > 0 )
);

