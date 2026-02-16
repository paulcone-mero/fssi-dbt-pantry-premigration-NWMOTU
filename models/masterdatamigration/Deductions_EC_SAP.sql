--  Load in Master table of deductions (if neccessary / first NWBELF)

{{
  config(
    post_hook=
            "
            UPDATE {{ this }} SET DeductionCode = '' WHERE DeductionCode IS NULL;
            UPDATE {{ this }} SET InfoType = '' WHERE InfoType IS NULL;
            UPDATE {{ this }} SET InfoTypeDesc = '' WHERE InfoTypeDesc IS NULL;
            UPDATE {{ this }} SET ECP_WageType = '' WHERE ECP_WageType IS NULL;
            UPDATE {{ this }} SET  ECP_WageTypeDesc = '' WHERE ECP_WageTypeDesc IS NULL;
            UPDATE {{ this }} SET  Source = '' WHERE Source IS NULL;
            UPDATE {{ this }} SET RB_WageType = '' WHERE RB_WageType IS NULL;
            UPDATE {{ this }} SET ExtBankXferPAYEE = '' WHERE ExtBankXferPAYEE IS NULL;
            UPDATE {{ this }} SET MiscComment = '' WHERE MiscComment IS NULL;
            " 
)
}}

with stg_deductions_ec_sap_src as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP_Src') }}
)

SELECT 
    Who as BusUnit
    ,cast(DeductionCode as varchar(12)) as DeductionCode
    ,Description 
    ,Infotype
    ,InfotypeDescription as InfoTypeDesc
    ,SourceECorECP as Source
    ,ECPWagetype as ECP_WageType
    ,ECPWagetypeDescription as ECP_WageTypeDesc
    ,ReducingBalanceWageType as RB_WageType
    ,ExternalBankTransferPAYEECode as ExtBankXferPAYEE
    ,cast('' as varchar(56)) as MiscComment
FROM
    stg_deductions_ec_sap_src