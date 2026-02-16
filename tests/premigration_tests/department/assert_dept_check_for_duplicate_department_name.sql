-- Check for duplicate department name

with test_stg_ex_department as (
    select
        *
    from
        {{ ref('ex_Department')}}
)

SELECT 
    SF_DeptName
    , count(*) as CNT
    , 'Duplicate Dept Names' as comments
    FROM 
    test_stg_ex_department A
group  by 
    SF_DeptName 
HAVING 
    COUNT(*) > 1
--ORDER BY SAPDeptDesc;