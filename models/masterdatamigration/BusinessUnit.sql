-- Business Unit
-- Sample DBT Model 4th September 2025
-- This model is to load data into BusinessUnit table in DWH
-- This model will be run as part of master data migration
 {{
  config(
    post_hook=
            "
            delete {{ this }} where BusinessUnitCode = '{{ var('busunit')}}';
            
            INSERT {{ this }}
	        (ColA,ColB ,BusinessUnitCode, BusinessUnitName , BusinessUnitName_US, BusinessUnitName_GB , Status, LegalEntity , ParentBusinessUnit, Region )
		    VALUES ('','01/01/1900','{{ var('busunit')}}', 'NW Motueka','NW Motueka','NW Motueka','A','COOP', NULL, '9N');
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
    