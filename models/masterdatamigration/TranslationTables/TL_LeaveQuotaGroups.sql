--Leave quota groups

{{
  config(
    post_hook=
            "
                DELETE {{ this }}  WHERE BusUnit = '{{ var('busunit')}}';

                -- #8806 - add TimeProfile
                
                INSERT INTO {{ this }} (BusUnit, BusUnitName, ALTableCode, A.ALTableDesc, ABSQTAGRP, PG_EmpID_Override, TimeProfile)
                    VALUES  ( '{{ var('busunit')}}', 'NWMOTU',  'CASUAL',   'CASUAL 8%',        'NZ00000098','','98_COOP_CASUAL')
                        ,   ( '{{ var('busunit')}}', 'NWMOTU',  'PROFILED', 'Weekly Rostered',  'NZ00000030','','30_COOP_R')
                        ;
            " 
)
}}

with stg_tl_leavequotagroups as (
    select
        *
    from
        {{ source('masterdatamigration','TL_LeaveQuotaGroups') }}
)

SELECT 
    * 
FROM 
    stg_tl_leavequotagroups  
-- WHERE 
--     BusUnit = '{{ var('busunit')}}'
