with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),

test_NextOfKin as (
    select
        *
    from
        {{ source('staging','NextOfKin') }}
)

SELECT 'Missing Relation Type for emergency contact' as Comment,A.EmployeeCode, B.Relation, CONCAT(B.FirstNames,' ',B.LastName) as FullName
	FROM test_employee A INNER JOIN test_NextOfKin B
		ON A.EmployeeCode = B.EmployeeCode 	
        WHERE A.TerminationDate IS NULL 
        AND B.Relation IS NULL
        AND B.HomePhone IS NULL 
        AND B.OfficePhone IS NULL 
        AND B.MobilePhone IS NULL;

