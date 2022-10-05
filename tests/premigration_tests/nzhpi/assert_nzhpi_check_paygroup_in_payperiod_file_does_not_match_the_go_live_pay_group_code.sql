-- Check the Pay Group is correct
with test_stg_hpi_payperiods as (
    select
        *
    from
        {{ ref('HPI_PayPeriods') }}
),
test_stg_tl_employmenttype as (
    select
        *
    from
        {{ ref('TL_EmploymentType') }}
)

SELECT 
    A.PayGroup
    , PaySequence
    ,'ERROR: Pay Group in Pay Period file does not match the Go Live Pay Group Code' as comments
FROM 
    test_stg_hpi_payperiods A
WHERE 
    NOT EXISTS 
	    (   
            SELECT 
                1 
            FROM 
                test_stg_tl_employmenttype B 
            WHERE 
                A.PayGroup = B.PayGroup_GoLive
		        AND 
                BusUnit = '{{ var('busunit')}}'
        )