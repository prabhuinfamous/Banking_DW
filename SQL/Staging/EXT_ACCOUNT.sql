CREATE TABLE ext_disp (
    disp_id    VARCHAR2(20),
    client_id  VARCHAR2(20),
    account_id VARCHAR2(20),
    disp_type  VARCHAR2(20)
)
ORGANIZATION external(
type oracle_loader
default directory raw_dir
access parameters(
records delimited by newline
skip = 1
badfile raw_dir:'ext_disp.bad'
logfile raw_dir:'ext_disp.log'
fields terminated by ';'
optionally enclosed by '"'
missing field values are null)
location('disp.csv')
)reject limit
unlimited;

INSERT INTO zkhu6dd.stg_disp (
    disp_id,
    client_id,
    account_id,
    disp_type
)
    SELECT
        disp_id,
        client_id,
        account_id,
        disp_type
    FROM
        zkhu6dd.ext_disp;