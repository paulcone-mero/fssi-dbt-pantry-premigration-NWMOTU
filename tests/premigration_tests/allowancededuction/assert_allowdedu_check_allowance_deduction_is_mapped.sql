-- Check allowance deduction is mapped

with test_stg_allow_dedn as (
    select
        *
    from
        {{ ref('Allow_Dedn') }}
)

SELECT 
    'To be mapped' as comments
    , * 
FROM 
    test_stg_allow_dedn 
WHERE 
    Mapped = ''