with test_stg_deductions_ec_sap as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP') }}
)

SELECT
    'Dedn or InfoType missing' as comments,
    *
FROM
    test_stg_deductions_ec_sap
WHERE
    DeductionCode = ''
    OR InfoType = '';