-- Check all cost centres are for the that market
with test_stg_leavesecmgr as (
    select
        *
    from
        {{ ref('TL_LeaveSecMgr') }}
)

SELECT 
    'ERROR: PG Dept not matched' as comments
    , * 
FROM 
    test_stg_leavesecmgr 
WHERE
    BusUnit = {{ var('busunit')}} 
AND 
    PG_DeptCode = ''
