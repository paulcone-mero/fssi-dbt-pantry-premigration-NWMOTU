-- PG SAP department mapping file
-- discussed with Ann on 17th Jan 2023 and removed the post script which delete the records from the same table
{{
  config(
    post_hook=
    
            "

    UPDATE {{ this }} 
    SET 
        PGDeptCode = SUBSTRING(PGDeptCode,1,3)
    WHERE
        SUBSTRING(PGDeptCode,4,4) = '.000'	;

            " 
)
}}

with stg_PGSAPdept_Src as (
    select
        *
    from
        {{ ref('PGSAPdept_Src') }}
)

select 
    cast(PGDeptCode as varchar(12)) as PGDeptCode
    ,cast(PGDeptDesc as varchar(30)) as PGDeptDesc
    ,cast(SAPDeptCode as varchar(12)) as  SAPDeptCode
    ,cast(SAPDeptDesc as varchar(30)) as  SAPDeptDesc
from
    stg_PGSAPdept_Src
    