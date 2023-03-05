 {{
  config(
        post_hook=
            "
            DELETE {{ this }}
            WHERE NAME_EN = 'OBSOLETE'  ;
            
            UPDATE {{ this }}
                SET WSdefault = replace(WSdefault,'R-','R_')
            " 
)
}}


with stg_SF_WorkSchedules as (
    select 
        *
    from
        {{ source('finaldatamigration','dm_SF_WorkSchedules_Src') }}
       
)

select * from stg_SF_WorkSchedules
