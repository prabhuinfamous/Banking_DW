create table dq_error(
error_id number generated always as identity,
job_id number not null,
rule_id varchar2(20) not null,
source_table varchar2(30) not null,
source_key varchar2(100),
bad_value varchar2(4000),
error_ts timestamp default systimestamp not null,
constraint pk_dq_err primary key (error_id),
constraint fk_job_log foreign key (job_id) references etl_job_log(job_id),
constraint fk_dq_rule foreign key (rule_id) references dq_rule(rule_id)
);
