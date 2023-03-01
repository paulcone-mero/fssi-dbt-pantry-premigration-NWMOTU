with stg_tl_map_positions_test as (
    select
        *
    from 
        {{ ref('TL_Map_Positions_test') }}
),
stg_tl_map_positions_prod as (
    select
        *
    from 
        {{ ref('TL_Map_Positions_prod') }}
)

{%- if  target.name == 'test' -%} 
SELECT 
    * 
FROM 
    stg_tl_map_positions_test
-- where
--     getdate() < cast('{{ var('DM_GoLive_Start')}}' as date)
-- union all
{%- elif target.name == 'prod'  -%}
SELECT 
    * 
FROM 
    stg_tl_map_positions_prod
-- where
--     getdate() >= cast('{{ var('DM_GoLive_Start')}}' as date)
{%- endif -%}
