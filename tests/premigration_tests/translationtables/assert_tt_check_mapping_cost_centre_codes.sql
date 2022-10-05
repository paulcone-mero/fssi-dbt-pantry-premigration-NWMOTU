--check mapping cost centre codes

with test_stg_tl_costcentrecodes as (
    select
        *
    from
        {{ source('masterdatamigration','TL_CostCentreCodes')}}
)

SELECT 
    'Mapping - Cost Centre Codes' as comments
    , * 
FROM 
    test_stg_tl_costcentrecodes
WHERE 
    BusUnit = '{{ var('busunit')}}'