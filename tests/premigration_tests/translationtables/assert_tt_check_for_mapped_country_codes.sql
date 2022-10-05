--MAPPED COUNTRY CODES

with test_stg_countrycodes as (
    select
        *
    from
        {{ ref('TL_CountryCodes')}}
)

SELECT 
    * 
FROM 
    test_stg_countrycodes
where 
    PG_CountryCode <> ''
