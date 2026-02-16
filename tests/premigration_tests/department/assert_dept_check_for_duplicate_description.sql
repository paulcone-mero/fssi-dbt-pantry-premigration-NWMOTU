-- Check for duplicate descriptions eg. Administration / Administrations

with test_stg_dm_department as (
    select
        *
    from
        {{ ref('dm_Department') }}
)

SELECT 
    distinct
    'CHECK for duplicate descriptions' as comments
    , SAPDeptDesc
    , count(*) as cnt
FROM 
    test_stg_dm_department 
group by SAPDeptDesc
having count(*) > 1
--ORDER BY SAPDeptDesc;
