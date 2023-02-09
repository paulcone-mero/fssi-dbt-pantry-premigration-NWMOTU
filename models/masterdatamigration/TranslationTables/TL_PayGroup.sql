--PayGroup

{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUNIT IN ( '{{ var('busunit')}}');

                INSERT INTO {{ this }} (BusUnit, BusUnitName, PayGroup_DM, PayGroup_GoLive, DM_PayDay, DM_PayDate_Increment, DM_PayType )
                    VALUES ( '{{ var('busunit')}}', 'NWHOKI', 'IJ', 'ZG', 'Wednesday', '3', 'Std')
                    -- , ( '{{ var('busunit')}}', 'NWASHB', 'FK', 'Y1', 'Tuesday', '2', 'Exec')
                    ;
            " 
)
}}

with stg_tl_paygroup as (
    select
        *
    from
        {{ source('masterdatamigration','TL_PayGroup') }}
)

SELECT 
    * 
FROM 
    stg_tl_paygroup
-- WHERE 
--     BusUNIT IN ( '{{ var('busunit')}}')
	--order by BusUnitName;