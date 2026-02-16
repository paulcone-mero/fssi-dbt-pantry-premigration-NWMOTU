-- If any are null, will need to map to a SF code

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
    'These need to be mapped to a SF code - cannot be null' as comments
    , * 
FROM 
    [DM_PRE_MIG_CHECKS].dbo.dm_PA2001_Absences_Future_NWBELF_APR21 
WHERE 
SF_SubType IS NULL