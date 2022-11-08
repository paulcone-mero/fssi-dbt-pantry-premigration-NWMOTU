with test_stg_deductions_ec_sap as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP') }}
)

SELECT
    'Info Type Description missing' as comments,
    *
FROM
    test_stg_deductions_ec_sap
WHERE
    InfoTypeDesc = '';