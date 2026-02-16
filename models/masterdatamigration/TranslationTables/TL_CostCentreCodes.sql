--CostCentreCodes


{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

              --  INSERT INTO {{ this }} (BusUnit, BusUnitName, PG_CCCode, SF_CCCode, PG_CCdesc, SF_CCdesc)
              --    VALUES  ( '{{ var('busunit')}}', 'NWMOTU', '80018880', '80010008001030', 'Security Company', 'Administration')
              --          ;
            " 
)
}}

with stg_tl_costcentrecodes as (
    select
        *
    from
        {{ source('masterdatamigration','TL_CostCentreCodes') }}
)

SELECT 
    * 
FROM 
    stg_tl_costcentrecodes
-- WHERE 
--     BusUnit = '{{ var('busunit')}}'
