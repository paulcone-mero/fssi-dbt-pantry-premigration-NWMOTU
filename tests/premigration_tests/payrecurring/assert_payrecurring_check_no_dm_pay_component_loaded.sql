with test_stg_dm_tl_component as (
    select
        *
    from
        {{ ref('dm_TL_Component') }}
)
SELECT
    'ERROR - no pay components loaded' as comments,
    count(*) as CNT
FROM
    test_stg_dm_tl_component
HAVING
    COUNT(*) = 0;