--check quantity hours and days both are null

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
    * 
FROM test_stg_advance_leave
where 
    Quantity_Hours  IS NULL 
    and 
    Quantity_Days IS NULL
