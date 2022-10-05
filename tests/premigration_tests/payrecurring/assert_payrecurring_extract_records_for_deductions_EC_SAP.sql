
--'DEDUCTIONS loaded into DM_MASTER database'

with test_stg_deductions_ec_sap as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP') }}
)
SELECT
'DEDUCTIONS loaded into DM_MASTER database' as comments,
    *
FROM
    test_stg_deductions_ec_sap