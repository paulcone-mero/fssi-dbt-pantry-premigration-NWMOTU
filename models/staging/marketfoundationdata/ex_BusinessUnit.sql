--ex_BusinessUnit

with stg_mst_businessunit as (
    select
        *
    from
        {{ ref('BusinessUnit') }}
)

SELECT 
    BusinessUnitCode
    , BusinessUnitName
    , BusinessUnitName as BusinessUnitName_US
    , BusinessUnitName as BusinessUnitName_GB
    , Status
    , LegalEntity
    , ParentBusinessUnit
    , Region
FROM 
    stg_mst_businessunit WHERE BusinessUnitCode = '{{ var('busunit')}}';