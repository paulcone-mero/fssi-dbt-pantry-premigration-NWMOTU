

with test_stg_absencecodes as (
    select
        *
    from
        {{ ref('TL_AbsenceCodes')}}
)

SELECT
    *
FROM
    test_stg_absencecodes
-- ORDER BY
--     PG_AllowanceCode;