--Leave quota groups

{{
  config(
    post_hook=
            "
                DELETE {{ this }}  WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO {{ this }} (BusUnit, BusUnitName, ALTableCode, A.ALTableDesc, ABSQTAGRP, PG_EmpID_Override)
                    VALUES  ( '{{ var('busunit')}}', 'NWBELF',  'PART8%', 'CASUAL / PAYG 8%', 'NZ00000098','')
                        , ( '{{ var('busunit')}}', 'NWBELF',  'PROFILED', 'Weekly Rostered', 'NZ00000030','')
                        ,  ( '{{ var('busunit')}}', 'NWBELF',  'PROFILED5', 'Weekly Rostered 5 weeks', 'NZ00000031','')
                        ,  ( '{{ var('busunit')}}', 'NWBELF',  '', '', 'NZ00000099','')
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
