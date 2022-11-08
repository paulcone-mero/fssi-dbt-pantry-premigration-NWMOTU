--Check each Division has a valid parent Business Unit 

with test_mst_business_unit as (
    select
        *
    from
        {{ ref('BusinessUnit')}}
),
    test_mst_division as (
    select
        *
    from
        {{ ref('Division')}}
)

SELECT 
    concat('Division ',DivisionCode,' has invalid Parent Business Unit: "', ParentBusinessUnit,'"') AS ERROR
FROM 
    test_mst_division
WHERE 
    ParentBusinessUnit NOT IN (
                                SELECT 
                                    BusinessUnitCode 
                                FROM 
                                    test_mst_business_unit
                                )
	AND 
    ParentBusinessUnit NOT LIKE '%FS01%'