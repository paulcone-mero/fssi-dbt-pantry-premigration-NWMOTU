with test_stg_dm_tl_component as (
    select
        *
    from
        {{ ref('dm_TL_Component') }}
)


SELECT
'PAY COMPONENTS LOADED' as comments,
    *
FROM
    test_stg_dm_tl_component
-- order by
--     PayCompCode;