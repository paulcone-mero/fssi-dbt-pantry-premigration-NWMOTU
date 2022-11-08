-- Set the SAP cost centre code
-- ERROR - COST CENTRES NEED TO BE REMAPPED - SET UP MAPPING TABLE
with test_stg_dm_department as (
    select
        *
    from
        {{ ref('dm_Department') }}
)

SELECT 
    'ERROR - COST CENTRES NEED TO BE REMAPPED - SET UP MAPPING TABLE' as comments
    , * 
FROM 
    test_stg_dm_department 
WHERE 
    SAPCostCentreCode = '000'
