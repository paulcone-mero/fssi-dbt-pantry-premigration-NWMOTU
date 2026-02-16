--Division

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE Divn_BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }}
                (Divn_BusUnit, DivisionCode, BusUnitName, GM_FirstName, GM_LastName, GM_PG_EmpID, HR_Mgr_FirstName ,HR_Mgr_LastName, HR_PG_EmpID, Sec_Mgr_FirstName, Sec_Mgr_LastName, Sec_Mgr_PG_EmpID)
                VALUES ('{{ var('busunit')}}', '50000049','NWMOTU', 'Nicola', 'Hollyer', '99010', 'Nicola','Hollyer', '99010', 'Nicola', 'Hollyer', '99010'); 
                
            -- Only define the first name of the first name should the employee got 2 first names -Michelle

            " 
)
}}

with stg_tl_division as (
    select
        *
    from
        {{ source('masterdatamigration','TL_DivnHead') }}
)

select
    *
from
    stg_tl_division