with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
)

SELECT 
	'Warning: Work Email address  may not have valid suffix - please check if valid' as Observation ,
	EmployeeCode, 
	WorkEmail
FROM 
	test_employee  
WHERE 
	TerminationDate IS NULL
		AND CHARINDEX('co.nz',WorkEmail) < 1 and CHARINDEX('.com',WorkEmail) < 1 and CHARINDEX('.co.uk',WorkEmail) < 1 
		AND CHARINDEX('.nz',WorkEmail) < 1 AND CHARINDEX('.jp',WorkEmail) < 1 
	    AND CHARINDEX('.it',WorkEmail) < 1 AND CHARINDEX('.ca',WorkEmail) < 1
		AND CHARINDEX('.in',WorkEmail) < 1 AND CHARINDEX('.org',WorkEmail) < 1
		AND CHARINDEX('.net',WorkEmail) < 1 AND CHARINDEX('.de',WorkEmail) < 1
		AND CHARINDEX('.id',WorkEmail) < 1 
        AND WorkEmail <> '' AND WorkEmail IS NOT NULL
        ;

    