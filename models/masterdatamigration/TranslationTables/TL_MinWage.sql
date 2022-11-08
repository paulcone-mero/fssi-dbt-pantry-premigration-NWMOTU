--minimum wages

{{
  config(
    post_hook=
            "
            DELETE {{ this }} ;

            INSERT INTO {{ this }} (MinWage)
                VALUES ( '21.2000') 

            " 
)
}}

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