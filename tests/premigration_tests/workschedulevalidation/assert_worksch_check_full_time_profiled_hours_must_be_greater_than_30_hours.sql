-- If Full time, profiled hours must be >= 30 hours. If not, set employee to PART time

with test_stg_dm_workschedules as (
    select
        *
    from
        {{ ref('dm_WorkSchedules') }}
)

select 
      GETDATE() as currentdate
    , PG_EmpID
    , 'SF_UserID Employee has profiled hours < 30 but is classified as FULL time - Issue' as comment1
    , 'Employee Status changed to PART for work schedule validation - Action Taken' as comment2
    , '0001-02_WorkSchedule_Validation_PreMig' as scriptname
    , 'JIRA' as JIRA
FROM 
    test_stg_dm_workschedules
WHERE 
    EmployeeStatusCode like '%FULL%' 
    and  
    TotalProfiledHours < 30 