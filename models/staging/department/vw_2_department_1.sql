-- 
{{ config(materialized='view', enabled=true) }}


with stg_ex_department as (
    select
        *
    from
        {{ ref('ex_Department') }}
)

SELECT 
    SF_DeptCode 
    ,SF_DeptName_US
    ,SF_DeptName
    ,SF_DeptName_GB
    ,StatusA
    ,ParentDeptCode
    ,'' as SAPCostCentreCode
    ,LocnCode
    ,ParentDivn
FROM
    stg_ex_department 