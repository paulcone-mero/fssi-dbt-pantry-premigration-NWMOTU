-- Check all cost centres are for the that market
with test_stg_dm_department as (
    select
        *
    from
        {{ ref('dm_Department') }}
)

Select 
    'All CCs should map to the correct market ID' as comments
    , * 
FROM 
    test_stg_dm_department 
WHERE 
    SUBSTRING (SAPCostCentreCode,1,4) <> '{{ var('busunit')}}'
