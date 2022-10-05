 -- Job Classifications equate to positions in Pay Global

 {{
  config(
    post_hook=
            "
             UPDATE 
                {{ this }} 
                SET 
                    JobName_Default = B.JobName_Default	, STATUS = B.Status, Paygrade = B.Paygrade, BusUnit = ''
                FROM 
                    {{ this }} A 
                INNER JOIN 
                    {{ ref('TL_JobClass_SF_Extract')}} B 
                ON 
                    A.SF_JobCode = B.SF_JobCode
                WHERE 
                    convert(varchar, A.StartDate, 103) = convert(varchar, B.StartDate, 103);
            
                -- Anything that has a Band or a Level is FSSI - anything else can be used by a market
	
                UPDATE {{ this }} SET BusUnit = 'FSSI' WHERE Paygrade NOT LIKE '%NOPAYGRADE%' and Paygrade NOT LIKE '%NO PAYGRADE%';
                UPDATE {{ this }} SET BusUnit = 'Market' WHERE BusUnit = '';
                UPDATE {{ this }} SET Paygrade = 'NOPAYGRADE' WHERE Paygrade LIKE '%NOPAYGRADE%' or Paygrade LIKE '%NO PAYGRADE%';

            " 
)
}}



with stg_JobClass_SF_Extract as (
    select
        *
    from
        {{ ref('TL_JobClass_SF_Extract') }}
)

SELECT  
    MAX(STARTDATE) as StartDate
    , cast(SF_JobCode as varchar(10)) as SF_JobCode
    , cast('' as varchar(128))  as JobName_Default
    , cast('' as varchar(50)) as Status
    , cast('' as varchar(50)) as Paygrade
    , cast('' as varchar(50)) as BusUnit
FROM 
    stg_JobClass_SF_Extract
GROUP BY 
    SF_JobCode