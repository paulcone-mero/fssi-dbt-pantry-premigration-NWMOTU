--CostCentreCodes


{{
  config(
    post_hook=
            "
                DELETE {{ this }};

            " 
)
}}

with stg_tl_countrycodes as (
    select
        *
    from
        {{ source('masterdatamigration','TL_CountryCodes') }}
)

SELECT 
    * 
FROM 
    stg_tl_countrycodes

