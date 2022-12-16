-- Confirm employees who will NOT be migrated (ie) identify their clocking records
-- Check data migration database SET up with correct business unit code AND clocking records identified

with test_stg_tl_clockingrecords as (
    select
        *
    from
        {{ ref('TL_ClockingRecords') }}
)

SELECT  
    GETDATE() as currentdate
    , PG_EmpID_Clock
    --, ''
    , 'Used as a clocking record in PG.     ' + PG_EmpID_Clock + ' - ' + FirstName + ' ' + LastName as comment1s
    ,'Will not be migrated into SF' as ActionTaken
	, '0000-Health Checks_Markets_Migration'  as script_name
FROM 
    test_stg_tl_clockingrecords 
WHERE 
    BusUnit = '{{ var('busunit')}}'