-- Check for location code is available

with test_stg_ex_location as (
    select
        *
    from
        {{ ref('ex_Location') }}
)

SELECT 
    'Locations =  ' as comments
    , * 
    FROM 
test_stg_ex_location