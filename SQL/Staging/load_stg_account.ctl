options (skip=1)
load data
infile 'E:\Project-Fulltime\Banking_DW\Data\Raw\account.csv'
badfile 'E:\Project-Fulltime\Banking_DW\Data\Raw\account.bad'
append into table zkhu6dd.stg_account
fields terminated by ';'
optionally enclosed by '"'
trailing nullcols(
    account_id,
    district_id,
    frequency,
    open_date,
    load_ts
)