-- Set the SAP cost centre code
-- ERROR - COST CENTRES NEED TO BE REMAPPED - SET UP MAPPING TABLE
with test_stg_dm_department as (
    select
        *
    from
        {{ ref('dm_Department') }}
),
    test_stg_tl_costcentrecodes as (
    select
        *
    from
        {{ ref('TL_CostCentreCodes') }}
)

SELECT 
    GETDATE() as currentdate
    , CONCAT('Dept ', PGDeptCode, ' (', PGDeptDesc, ') cannot be mapped to cost centre') as comment1
    , CONCAT('Mapped to ', B.SF_CCCode, ' (', B.SF_CCdesc, ')') as comment2
	, '1003-02-Create_Market_Depts' as scriptname
FROM 
    test_stg_dm_department A 
INNER JOIN 
    test_stg_tl_costcentrecodes B 
ON 
    A.PGCostCentreCode = B.PG_CCCode
WHERE 
    SAPCostCentreCode = '000' 
    AND 
    SUBSTRING (A.PGCostCentreCode,1,4) = '{{ var('busunit')}}'
