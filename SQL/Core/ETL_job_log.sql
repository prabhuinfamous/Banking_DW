CREATE TABLE etl_job_log (
    job_id        NUMBER
        GENERATED ALWAYS AS IDENTITY,
    job_name      VARCHAR2(100) NOT NULL,
    start_ts      TIMESTAMP DEFAULT systimestamp NOT NULL,
    end_ts        TIMESTAMP,
    status        VARCHAR2(20) DEFAULT 'RUNNING' NOT NULL,
    rows_read     NUMBER,
    rows_passed   NUMBER,
    rows_failed   NUMBER,
    error_message VARCHAR2(4000),
    CONSTRAINT pk_job_log PRIMARY KEY ( job_id ),
    CONSTRAINT ck_job_log_status
        CHECK ( status IN ( 'RUNNING', 'SUCCESS', 'FAILED' ) )
);