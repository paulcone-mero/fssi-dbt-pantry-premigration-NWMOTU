with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
)

SELECT 'Email address  must have valid suffix' as Comment ,EmployeeCode, Email, WorkEmail
	FROM test_employee  WHERE TerminationDate IS NULL
		AND CHARINDEX('co.nz',Email) < 1 and CHARINDEX('.com',Email) < 1 and CHARINDEX('.co.uk',Email) < 1 
		AND CHARINDEX('.nz',Email) < 1 AND CHARINDEX('.jp',Email) < 1 
		AND Email <> '' AND Email IS NOT NULL
        ;

    