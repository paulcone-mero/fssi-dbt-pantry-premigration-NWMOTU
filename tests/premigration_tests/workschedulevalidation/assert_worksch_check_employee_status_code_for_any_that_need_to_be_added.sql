-- Check employee status code for any that may need to be added
/***
Full time and part time for retail were defined as:
	30+ (30 inclusive) as full time 
	<30 as part time 
***/
with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
)

select 
    distinct 
    EmployeeStatuscode
    , 'If Employee Status Code found, need to add additional check for FULL / PART into this scipt'  as comments
FROM 
    test_stg_employee 
WHERE 
    TerminationDate IS NULL
	AND EmployeeStatusCode NOT LIKE '%PART%' AND EmployeeStatusCode NOT LIKE '%FULL%' 
	AND EmployeeStatusCode not like '%casual%' AND EmployeeStatusCode NOT LIKE '%WORK%' AND EmployeeStatusCode <> 'WPROP'
	AND EmployeeStatusCode not like '%PROP%' 
