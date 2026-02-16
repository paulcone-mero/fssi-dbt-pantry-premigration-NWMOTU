


with stg_dm_department as (
    select
        *
    from
       {{ ref('dm_Department')}}
),
    stg_ex_division as (
    select
        *
    from
        {{ ref('ex_Division')}}
    
),
    stg_ex_location as (
    select
       top 1 *
    from
        {{ ref('ex_Location')}}
    
)

SELECT 
    distinct 
    SFDeptCode as SF_DeptCode
    , SAPDeptDesc as SF_DeptName_US
    , SAPDeptDesc as SF_DeptName
    , SAPDeptDesc as SF_DeptName_GB
    , 'A' as StatusA
    , '' as ParentDeptCode
    , SAPCostCentreCode as SAPCostCentreCode
    , (SELECT LocationCode FROM stg_ex_location) as LocnCode
    , (SELECT DivisionCode FROM stg_ex_division) as ParentDivn
FROM 
    stg_dm_department 
WHERE 
    Store_Dept <> ''