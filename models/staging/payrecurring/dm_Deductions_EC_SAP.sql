--  Extract deductions for specific business unit

{{
  config(
    post_hook=
    
            "
            
            UPDATE {{ this }} SET BusUnit = '{{ var('busunit')}}';

            " 
            
)
}}
with stg_mst_deductions_ec_sap as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP') }}
)


SELECT 
    * 
FROM 
    stg_mst_deductions_ec_sap
-- WHERE 
--     BusUnit = '{{ var('DM_PG_StoreID')}}'