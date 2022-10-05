--'DEDUCTION MAPPING LOADED'


with test_stg_dm_deductions_ec_sap as (
    select
        *
    from
        {{ ref('dm_Deductions_EC_SAP') }}
)

SELECT
'DEDUCTION MAPPING LOADED' as comments,
    *
FROM
    test_stg_dm_deductions_ec_sap