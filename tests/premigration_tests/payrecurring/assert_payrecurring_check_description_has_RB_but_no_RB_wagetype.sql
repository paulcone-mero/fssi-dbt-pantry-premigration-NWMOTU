with test_stg_deductions_ec_sap as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP') }}
)

SELECT
    'Identified as (RB) but no RB Wage Type' as comments,
    *
FROM
    test_stg_deductions_ec_sap
WHERE
    Description like '%RB%'
    AND RB_WageType = '';