-- Confirm employees who will NOT be PAID

with test_stg_tl_unpaidemployees as (
    select
        *
    from
        {{ ref('TL_UnpaidEmployees') }}
)

SELECT  
    GETDATE() as currentdate
    , PG_EmpID
    --, ''
    ,'This employee is NOT paid: ' + PG_EmpID + ' - ' + FirstName + ' ' + LastName as comment1
    ,'FYI only' as comment2
    ,' 0000-Health Checks_Markets_Migration' as script_name
FROM 
    test_stg_tl_unpaidemployees
WHERE 
    BusUnit = '{{ var('busunit')}}' 
