--check mapping paygroup

with test_stg_tl_paygroup as (
    select
        *
    from
        {{ source('masterdatamigration','TL_PayGroup')}}
)
SELECT 
    'Mapping - Pay Group' as comments
    , * 
FROM 
    test_stg_tl_paygroup
WHERE 
    BusUNIT IN ( '{{ var('busunit')}}')
	--order by BusUnitName;