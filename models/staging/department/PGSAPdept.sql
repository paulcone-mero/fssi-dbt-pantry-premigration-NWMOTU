-- PG SAP department mapping file

 {{
  config(
    post_hook=
            "
            delete {{ this }};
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
    cast('' as varchar(12)) as PGDeptCode
    ,cast('' as varchar(30)) as PGDeptDesc
    ,cast('' as varchar(12)) as  SAPDeptCode
    ,cast('' as varchar(30)) as  SAPDeptDesc
from
    stg_PGSAPdept_Src
    