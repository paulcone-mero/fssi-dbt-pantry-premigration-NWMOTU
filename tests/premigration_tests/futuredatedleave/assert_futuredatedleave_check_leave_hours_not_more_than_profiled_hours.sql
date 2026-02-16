-- Leave request cannot be more than the profiled hours
-- Set error where the leave hours are more than the profiled hours

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
    'Future dated leave - will need to be entered manually post migration' as comments
    , LegacyEmpID as Legacy_Emp_Id
    , Quantity_Hours as QuantityHours
    , HoursProfileLeave as Hours_Profile_Leave
    ,* 
FROM 
    test_stg_advance_leave
    WHERE 
    PG_LeaveStartDate <>  PG_LeaveEndDate 
    AND 
    Quantity_Hours > HoursProfileLeave