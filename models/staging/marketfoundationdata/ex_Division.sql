--ex_Division

with stg_mst_division as (
    select
        *
    from
        {{ ref('Division') }}
)

SELECT	
    DivisionCode
    , DivisionName as DivisionName_US
    , DivisionName
    , DivisionName as DivisionName_GB
    , Status
    , ParentDivision,
     ParentBusinessUnit
FROM 
    stg_mst_division 
WHERE 
    ParentBusinessUnit = '{{ var('busunit')}}'