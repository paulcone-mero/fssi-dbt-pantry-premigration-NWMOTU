-- Check for any future appointments - this may impact on position extract

with test_stg_appointment as (
    select
        *
    from
        {{ source('staging','Appointment')}}
)

SELECT 
    EmployeeCode
    --, ''
    , CONCAT ('WAP Code: ', WAPCode, ' has a start date >= Go Live date') as comments
    , CONCAT('Check results in extract of posn data - Commencement date = ',CONVERT(VARCHAR, CommencementDate,112)) as ActionReqd
FROM 
    test_stg_appointment
WHERE 
    ExpiryDate IS NULL 
    AND 
    CONVERT(VARCHAR, CommencementDate,112) >= '{{ var('DM_GoLive_Start')}}'
