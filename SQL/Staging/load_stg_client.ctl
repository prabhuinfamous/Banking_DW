options (skip=1)
load data
infile 'E:\Project-Fulltime\Banking_DW\Data\Raw\client.csv'
badfile 'E:\Project-Fulltime\Banking_DW\Data\Raw\client.bad'
append into table zkhu6dd.stg_client
fields terminated by ';'
optionally enclosed by '"'
trailing nullcols
(
client_id,
birth_number,
district_id
)