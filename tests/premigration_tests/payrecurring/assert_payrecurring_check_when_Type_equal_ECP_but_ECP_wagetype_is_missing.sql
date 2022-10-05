with test_stg_deductions_ec_sap as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP') }}
)

SELECT
    'Type = ECP but ECP Wage Type is missing' as comments,
    *
FROM
    test_stg_deductions_ec_sap
WHERE
    ECP_WageType = 'ECP'
    AND ECP_WageType = '';