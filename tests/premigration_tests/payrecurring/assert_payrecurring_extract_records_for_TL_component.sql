--'PAY COMPONENTS loaded into DM_MASTER database'

with test_stg_tl_component as (
    select
        *
    from
        {{ ref('TL_Component') }}
)
SELECT
'PAY COMPONENTS loaded into DM_MASTER database' as comments,
    *
FROM
    test_stg_tl_component
-- order by
--     PayCompCode;