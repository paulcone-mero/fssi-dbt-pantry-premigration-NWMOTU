-- Check for duplicate descriptions eg. Administration / Administrations

with test_stg_dm_department as (
    select
        *
    from
        {{ ref('dm_Department') }}
)

SELECT 
    'SF Dept Code needs to be updated manually' as comments
    , * 
FROM 
    test_stg_dm_department
where 
    SFDeptCode = ''
