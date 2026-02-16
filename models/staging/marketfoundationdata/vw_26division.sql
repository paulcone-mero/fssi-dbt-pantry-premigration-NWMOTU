-- 
{{ config(materialized='view', enabled=true) }}


with stg_ex_division as (
    select
        *
    from
        {{ ref('ex_Division') }}
)

SELECT 
    '01/01/1900' as 'Start Date'
    ,DivisionCode as 'Code'
    ,DivisionName_US as 'US English'
    ,DivisionName as 'Default Value'
    ,DivisionName_GB as 'English'
    ,Status as 'Status'
    ,'' as 'Head of Division'
    ,ParentDivision as 'Division.Code'
    ,ParentBusinessUnit as 'Division.Business Unit Code'
FROM
    stg_ex_division 