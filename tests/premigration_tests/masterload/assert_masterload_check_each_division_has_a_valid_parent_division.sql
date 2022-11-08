--Check each Division has a valid Parent Division

with test_mst_division as (
    select
        *
    from
        {{ ref('Division')}}
)

SELECT 
    concat('Division ', DivisionCode,' has invalid Parent Division: "', ParentDivision,'"') AS ERROR
FROM 
    test_mst_division
WHERE 
    ParentDivision NOT IN (
                            SELECT 
                                DivisionCode 
                            FROM 
                                test_mst_division)
	AND 
        ParentDivision <> ''