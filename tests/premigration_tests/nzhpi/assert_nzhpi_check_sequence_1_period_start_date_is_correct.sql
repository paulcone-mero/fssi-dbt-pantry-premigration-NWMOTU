-- Check the Pay Group is correct
with test_stg_hpi_payperiods as (
    select
        *
    from
        {{ ref('HPI_PayPeriods') }}
)

SELECT 
    'Sequence 1 Period Start Date' as comments
    ,PeriodStart 
FROM 
    test_stg_hpi_payperiods 
where 
    PaySequence = '1'