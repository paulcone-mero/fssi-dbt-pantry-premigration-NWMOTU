with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
)

SELECT 'Warning: Email address  may not have valid suffix - please check if valid' as Comment ,EmployeeCode, Email, WorkEmail
	FROM test_employee  WHERE TerminationDate IS NULL
		AND CHARINDEX('co.nz',Email) < 1 and CHARINDEX('.com',Email) < 1 and CHARINDEX('.co.uk',Email) < 1 
		AND CHARINDEX('.nz',Email) < 1 AND CHARINDEX('.jp',Email) < 1 
		AND CHARINDEX('.in',Email) < 1 AND CHARINDEX('.it',Email) < 1 
        AND Email <> '' AND Email IS NOT NULL
        ;

    