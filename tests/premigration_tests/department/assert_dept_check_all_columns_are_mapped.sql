-- Check all cost centres are for the that market
with test_stg_dm_department as (
    select
        *
    from
        {{ ref('dm_Department') }}
)

select 
    'CHECK all cols mapped' as comments
    , * 
from 
    test_stg_dm_department 
--ORDER BY SAPDeptDesc;