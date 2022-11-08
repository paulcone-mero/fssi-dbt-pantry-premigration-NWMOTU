--COUNTRY CODES - FULL LIST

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
-- ORDER BY 
--     CountryName
