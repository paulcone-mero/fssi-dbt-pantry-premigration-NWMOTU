--Leave quota groups

{{
  config(
    post_hook=
            "
                DELETE {{ this }}  WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO {{ this }} (BusUnit, BusUnitName, ALTableCode, A.ALTableDesc, ABSQTAGRP, PG_EmpID_Override)
                    VALUES  
                              ( '{{ var('busunit')}}', 'NWHOKI',  'CASUAL 08', 'CASUAL 8%', 'NZ00000098','')
		                    , ( '{{ var('busunit')}}', 'NWHOKI',  'PROFILED', 'Weekly Rostered', 'NZ00000030','')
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
