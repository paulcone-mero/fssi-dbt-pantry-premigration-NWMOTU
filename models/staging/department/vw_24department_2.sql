-- 
{{ config(materialized='view', enabled=true) }}


with stg_ex_department as (
    select
        *
    from
        {{ ref('ex_Department') }}
)

SELECT 
    '01/01/2021' as effectiveStartDate
    ,SF_DeptCode as externalCode
    ,SF_DeptName_US as 'name.en_US'
    ,SF_DeptName as 'name.defaultValue'
    ,SF_DeptName_GB as 'name.en_GB'
    ,StatusA as effectiveStatus
    ,ParentDeptCode as 'parentDepartment.externalCode'
    ,[SAPCostCentreCode] as 'costCenter.externalCode' 
    ,LocnCode as 'cust_location.externalCode'
    ,ParentDivn as 'cust_toDivision.externalCode'
FROM
    stg_ex_department 