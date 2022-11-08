-- Check for any future appointments - this may impact on position extract

with test_stg_appointment as (
    select
        *
    from
        {{ source('staging','Appointment')}}
)

SELECT 
    GETDATE() as currentdate
    , EmployeeCode
    --, ''
    , CONCAT ('WAP Code: ', WAPCode, ' has a start date >= Go Live date') as comment1
    , CONCAT('Check results in extract of posn data - Commencement date = ',CONVERT(VARCHAR, CommencementDate,112)) as comment2
    , '0000-Health Checks_Markets_Migration' as script_name
FROM 
    test_stg_appointment
WHERE 
    ExpiryDate IS NULL 
    AND 
    CONVERT(VARCHAR, CommencementDate,112) >= '{{ var('DM_GoLive_Start')}}'
