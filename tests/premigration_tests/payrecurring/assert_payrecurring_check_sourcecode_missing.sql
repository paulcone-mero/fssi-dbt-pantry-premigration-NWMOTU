with test_stg_deductions_ec_sap as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP') }}
)

SELECT
    'Source Code missing' as comments,
    *
FROM
    test_stg_deductions_ec_sap
WHERE
    Source = '';