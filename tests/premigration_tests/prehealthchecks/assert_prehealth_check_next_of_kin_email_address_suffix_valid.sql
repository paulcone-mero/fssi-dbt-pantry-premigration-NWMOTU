with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
  test_next_of_kin as (
    select
        *
    from
        {{ source('staging','NextOfKin') }}
)

SELECT 
    'Warning: NOK Email address  may not have valid suffix - please check if valid' as Observation ,
    A.EmployeeCode, B.Email as 'Email Address'
	FROM 
    test_employee A 
INNER JOIN 
    test_next_of_kin B 
ON 
    A.EmployeeCode = B.EmployeeCode
WHERE TerminationDate IS NULL
		AND CHARINDEX('co.nz',B.Email) < 1 and CHARINDEX('.com',B.Email) < 1 and CHARINDEX('.co.uk',B.Email) < 1 
		AND CHARINDEX('.nz',B.Email) < 1 AND CHARINDEX('.jp',B.Email) < 1 
	    AND CHARINDEX('.it',B.Email) < 1 AND CHARINDEX('.ca',B.Email) < 1
		AND CHARINDEX('.in',B.Email) < 1 AND CHARINDEX('.org',B.Email) < 1
		AND CHARINDEX('.net',B.Email) < 1 AND CHARINDEX('.de',B.Email) < 1
		AND CHARINDEX('.id',B.Email) < 1 
        AND B.Email <> '' AND B.Email IS NOT NULL
        ;

    