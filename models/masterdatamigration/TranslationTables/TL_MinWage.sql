--minimum wages


with stg_tl_minwage as (
    select
        *
    from
        {{ source('masterdatamigration','TL_MinWage') }}
)

SELECT 
    * 
FROM 
    stg_tl_minwage