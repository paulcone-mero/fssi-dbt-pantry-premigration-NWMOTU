-- Check all cost centres are for the that market
with test_stg_leavesecmgr as (
    select
        *
    from
        {{ ref('TL_LeaveSecMgr') }}
)

SELECT 
    'Employee not the same as in TL table' as comments
    , EmployeeCode as EmployeeCode
    , Leave_SecMgr_FirstName as Leave_SecMgr_FirstName
    , FirstNames as FirstNames
    , Leave_SecMgr_LastName as Leave_SecMgr_LastName
    , LastName as LastName
FROM 
    test_stg_leavesecmgr A
INNER JOIN 
    {{ source('staging','employee')}} B 
ON 
    A.Leave_SecMgr_PG_EmpID = B.EmployeeCode
WHERE
    BusUnit = {{ var('busunit')}} 
AND 
    (A.Leave_SecMgr_FirstName <> B.FirstNames 
    OR 
    A.Leave_SecMgr_LastName <> B.LastName)
