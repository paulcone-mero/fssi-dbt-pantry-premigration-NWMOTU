-- Business Unit

 {{
  config(
    post_hook=
            "
            delete {{ this }} where BusinessUnitCode = '{{ var('busunit')}}';
            
            INSERT {{ this }}
	        (ColA,ColB ,BusinessUnitCode, BusinessUnitName , BusinessUnitName_US, BusinessUnitName_GB , Status, LegalEntity , ParentBusinessUnit, Region )
		    VALUES ('','01/01/1900','{{ var('busunit')}}', 'PnS Riccarton','PnS Riccarton','PnS Riccarton','A','COOP', '', '9C');
            UPDATE {{ this }} SET ParentBusinessUnit = '' WHERE ParentBusinessUnit IS NULL ;
            " 
)
}}

with stg_business_unit as (
    select
        *
    from
        --{{ source('masterdatamigration','BusinessUnit') }}
        {{ ref('BusinessUnit_Src') }}
)

select
    ColA
    ,ColB 
    , cast(BusinessUnitCode as varchar(20)) as BusinessUnitCode
    , BusinessUnitName 
    , BusinessUnitName_US
    , BusinessUnitName_GB 
    , Status
    , LegalEntity 
    , cast(ParentBusinessUnit as varchar(20)) as ParentBusinessUnit
    , Region
from
    stg_business_unit
    