with test_stg_tl_component as (
    select
        *
    from
        {{ ref('TL_Component') }}
)
SELECT
    'ERROR - no pay components loaded' as comments,
    count(*) as CNT
FROM
    test_stg_tl_component
HAVING
    COUNT(*) = 0;