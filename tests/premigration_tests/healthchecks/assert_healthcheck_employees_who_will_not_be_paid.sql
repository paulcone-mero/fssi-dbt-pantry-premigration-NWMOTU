-- Confirm employees who will NOT be PAID

with test_stg_tl_unpaidemployees as (
    select
        *
    from
        {{ ref('TL_UnpaidEmployees') }}
)

SELECT  
    PG_EmpID
    --, ''
    ,'FYI - This employee is NOT paid: ' + PG_EmpID + ' - ' + FirstName + ' ' + LastName as comments
FROM 
    test_stg_tl_unpaidemployees
WHERE 
    BusUnit = '{{ var('busunit')}}' 
