--  Load list of Pay Components applicable to this business unit
-- Location for data = [Pay Components] in the Objects layout sheet

{{
  config(
    post_hook=
    
            "
            -- UPDATE [DM_MASTER_PROD].dbo.TL_Component SET BaseCompGrp = '' where BaseCompGrp is null;
            -- UPDATE [DM_MASTER_PROD].dbo.TL_Component SET EndDatePayment = '1';
            -- UPDATE [DM_MASTER_PROD].dbo.TL_Component SET CompExtCode = 'COOP';
            -- UPDATE [DM_MASTER_PROD].dbo.TL_Component SET TaxTreat = '' where TaxTreat is null;
            -- UPDATE [DM_MASTER_PROD].dbo.TL_Component SET SelfServDesc = '' where SelfServDesc is null;
            -- UPDATE [DM_MASTER_PROD].dbo.TL_Component SET UsedCompPlan = '' where UsedCompPlan is null;
            -- UPDATE [DM_MASTER_PROD].dbo.TL_Component SET Rate = '' where Rate is null;
            -- UPDATE [DM_MASTER_PROD].dbo.TL_Component SET UOM = '' where UOM is null;
        
        -- #8833 replace hard-coded database name
            UPDATE {{ source('masterdatamigration','TL_Component') }} SET BaseCompGrp = '' where BaseCompGrp is null;
            UPDATE {{ source('masterdatamigration','TL_Component') }} SET EndDatePayment = '1';
            UPDATE {{ source('masterdatamigration','TL_Component') }} SET CompExtCode = 'COOP';
            UPDATE {{ source('masterdatamigration','TL_Component') }} SET TaxTreat = '' where TaxTreat is null;
            UPDATE {{ source('masterdatamigration','TL_Component') }} SET SelfServDesc = '' where SelfServDesc is null;
            UPDATE {{ source('masterdatamigration','TL_Component') }} SET UsedCompPlan = '' where UsedCompPlan is null;
            UPDATE {{ source('masterdatamigration','TL_Component') }} SET Rate = '' where Rate is null;
            UPDATE {{ source('masterdatamigration','TL_Component') }} SET UOM = '' where UOM is null;
            " 
)
}}

with stg_paycomponents_src as (
    select
        *
    from
        {{ ref('PayComponents_Src') }}
)

select
    *
from
    stg_paycomponents_src