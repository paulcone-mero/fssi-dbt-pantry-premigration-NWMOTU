

with test_stg_absencecodes as (
    select
        *
    from
        -- {{ ref('TL_AbsenceCodes')}}
        {{ source('masterdatamigration','TL_AbsenceCodes')}}
        
)

SELECT
    *
    , 'Absence Code Mapping: PG to SF' as comments
FROM
    test_stg_absencecodes
-- ORDER BY
--     PG_AllowanceCode;