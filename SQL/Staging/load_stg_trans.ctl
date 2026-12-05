options(skip = 1)
load data
infile 'E:\Project-Fulltime\Banking_DW\Data\Raw\trans.csv'
badfile 'E:\Project-Fulltime\Banking_DW\Data\Raw\trans.bad'
append into table zkhu6dd.stg_trans
fields terminated by ';'
optionally enclosed by '"'
trailing nullcols
(trans_id,account_id,open_date,trans_type,operation,amount,balance,k_symbol,bank,account)