
with stg_tl_component as (
    select
        *
    from
        {{ ref('TL_Component') }}
)

SELECT
    *
FROM
    stg_tl_component