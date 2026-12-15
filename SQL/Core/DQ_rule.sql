CREATE TABLE dq_rule (
    rule_id     VARCHAR2(20) NOT NULL,
    table_name  VARCHAR2(20) NOT NULL,
    column_name VARCHAR2(30),
    description VARCHAR2(400) NOT NULL,
    severity    VARCHAR2(10) DEFAULT 'REJECT' NOT NULL,
    CONSTRAINT pk_dq_rule PRIMARY KEY ( rule_id ),
    CONSTRAINT ck_dq_severity CHECK ( severity IN ( 'REJECT', 'WARN' ) )
);