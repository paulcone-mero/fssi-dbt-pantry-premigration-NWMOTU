-- 
{{ config(materialized='view', enabled=true) }}


with stg_ex_department as (
    select
        *
    from
        {{ ref('ex_Department') }}
)

SELECT 
    '01/01/2021' as 'Start Date'
    ,SF_DeptCode as 'Code'
    ,SF_DeptName_US as 'US English'
    ,SF_DeptName as 'Default Value'
    ,SF_DeptName_GB as 'GB English'
    ,StatusA as 'Status'
    ,ParentDeptCode as 'Department Code'
    ,[SAPCostCentreCode] as 'Cost Center Code' 
    ,LocnCode as 'Cust Location Code'
    ,ParentDivn as 'Cust Division'
FROM
    stg_ex_department 