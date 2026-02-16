-- Check for mandatory fields as these are used in the Position extract
with test_stg_dm_department as (
    select
        *
    from
        {{ ref('dm_Department') }}
)

SELECT 
    'Mandatory fields missing' as comments
    , * 
FROM 
    test_stg_dm_department 
where 
    SAPDeptCode = '' OR Store_Dept = ''
