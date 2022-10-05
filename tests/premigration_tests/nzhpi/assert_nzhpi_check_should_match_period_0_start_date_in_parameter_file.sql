-- Check the Pay Group is correct
with test_stg_hpi_payperiods as (
    select
        *
    from
        {{ ref('HPI_PayPeriods') }}
),
    test_stg_parameters as (
    select
        *
    from
        {{ ref('Parameters') }}
)

SELECT 
    'Should match Period 0 Start Date in Parameter file' as comment1
    , CONCAT(SUBSTRING(DM_Period0_Start,1,4),'-',SUBSTRING(DM_Period0_Start,5,2),'-',SUBSTRING(DM_Period0_Start,7,2)) as comment2
FROM 
    test_stg_parameters