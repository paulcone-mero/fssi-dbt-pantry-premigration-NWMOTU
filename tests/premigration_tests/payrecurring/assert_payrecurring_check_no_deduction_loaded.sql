with test_stg_deductions_ec_sap as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP') }}
)

SELECT
    'ERROR - no deductions loaded' as comments,
    count(*) as CNT
FROM
    test_stg_deductions_ec_sap
HAVING
    COUNT(*) = 0;