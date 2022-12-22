
with test_stg_TL_leavesecmgr as (
    select
        *
    from
        {{ ref('TL_LeaveSecMgr') }}
)

SELECT 
    'ERROR: SF Dept not matched' as comments
    , * 
FROM 
    test_stg_TL_leavesecmgr 
WHERE
    BusUnit = '{{ var('busunit')}}'
AND 
    SF_DeptCode = ''
