-- Check Business Unit has a valid Legal Entity
with test_mst_business_unit as (
    select
        *
    from
        {{ ref('BusinessUnit')}}
),
    test_seed_legal_entity as (
    select
        *
    from
        {{ ref('LegalEntity')}}
)


SELECT 
    concat('BusinessUnit ',BusinessUnitCode,' has invalid Legal Entity: "', LegalEntity,'"') AS ERROR
FROM 
    test_mst_business_unit
WHERE 
    LegalEntity NOT IN (
                        SELECT 
                            LegalEntityCode 
                        FROM 
                            test_seed_legal_entity
                        )