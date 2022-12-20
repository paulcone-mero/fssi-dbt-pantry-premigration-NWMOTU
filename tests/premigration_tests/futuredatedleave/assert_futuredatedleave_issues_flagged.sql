-- Check the units
-- Should only be Days and Hours

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

 
SELECT 
    DISTINCT 
    'Future dated leave - will need to be entered manually post migration' as ActionReqd
      , ErrorMsg_StartDate
      , ErrorMsg_EndDate
      , LegacyEmpID
      , PERNR
      , PG_AllowanceCode
      , PG_Quantity
      , CONVERT(VARCHAR,PG_LeaveStartDate,103) as PG_LeaveStartDate
      , CONVERT(VARCHAR,PG_LeaveEndDate,103) as PG_LeaveEndDate
      , TypeOfUnits
      , Quantity_Hours
      , Quantity_Days
      , PayFreq
      , HoursMonday
      , HoursTuesday
      , HoursWednesday
      , HoursThursday
      , HoursFriday
      , HoursSaturday
      , HoursSunday
      , HoursProfileLeave
      , MatchOnProfile
      , SF_SubType
      , PG_StdWeeklyHours
      , PG_WorkingDaysPerWeek
FROM  
    test_stg_advance_leave 
WHERE
    (ErrorMsg_StartDate <> '' OR ErrorMsg_EndDate <> '') 
    AND PG_AllowanceCode = 'ANNL'
