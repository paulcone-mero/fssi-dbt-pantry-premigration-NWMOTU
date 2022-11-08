-- check any records are null

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
    * 
FROM 
    test_stg_advance_leave
WHERE 
    SF_SubType in ('3050','3051') 
    and 
    Quantity_Days is null
