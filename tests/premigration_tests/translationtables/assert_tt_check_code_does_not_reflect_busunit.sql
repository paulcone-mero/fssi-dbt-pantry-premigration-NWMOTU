--check mapping CC code does not reflect BusUnit

with test_stg_tl_costcentrecodes as (
    select
        *
    from
        {{ source('masterdatamigration','TL_CostCentreCodes')}}
)

SELECT 
    'CC code does not reflect BusUnit' as comments
    , * 
FROM 
    [DM_MASTER_PROD].dbo.TL_CostCentreCodes 
WHERE 
    BusUnit = '{{ var('busunit')}}'
	AND 
    (SUBSTRING (SF_CCCode,1,4) <>  SUBSTRING (SF_CCCode,8,4) 
	OR SUBSTRING (SF_CCCode,1,4) <> '{{ var('busunit')}}'
	OR SUBSTRING (SF_CCCode,8,4) <> '{{ var('busunit')}}')