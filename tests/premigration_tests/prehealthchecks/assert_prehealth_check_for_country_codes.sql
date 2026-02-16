-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
--Country Codes. 
-- Purpose:	This Checks that any Country Code or Passport Country Code is mapped in the translation table TL_CountyCodes
-- Action:		If any Country Codes return a SF_CountryCode of NULL, you need to correct the Mapping

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),

    test_country_codes as (
    select 
        *
    from {{ source('masterdatamigration','TL_CountryCodes') }}

),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

SELECT 
    C.PG_Country
    , SF_CountryCode 
from 
	(
	SELECT 
        DISTINCT 
        CountryCode AS PG_Country 
    FROM 
        test_employee b
    WHERE 
        TerminationDate IS NULL 
        and 
        CountryCode IS NOT NULL
        and
	    not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records c 
                    where 
	                    b.employeecode = c.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )

	UNION ALL
	SELECT 
        DISTINCT 
        PassportCountryCode as PG_Country
    FROM 
        test_employee b
    WHERE 
        TerminationDate IS NULL 
        and 
        PassportCountryCode IS NOT NULL
        and
	    not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records c 
                    where 
	                    b.employeecode = c.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )

	) c
LEFT JOIN  
    test_country_codes T 
ON 
    c.PG_Country = t.PG_CountryCode 
WHERE 
    SF_CountryCode IS NULL
    
