 {{
  config(
    post_hook=
            "
            DELETE {{ this }}
            WHERE NAME_EN = 'OBSOLETE'  ;
            " 
)
}}


with stg_SF_WorkSchedules as (
    select 
        *
    from
        {{ ref('dm_SF_WorkSchedules_Src') }}
)

select * from stg_SF_WorkSchedules
