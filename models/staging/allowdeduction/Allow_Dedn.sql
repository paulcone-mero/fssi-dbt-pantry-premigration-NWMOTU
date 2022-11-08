-- 1. Extract departments associated with current employees
{{
  config(
    post_hook=
    
            "
            -- Below insert has been replaced with the main select statement
            -- INSERT INTO {{ this }}
            -- (BusUnit , Type , DeductionCode , Description )
            --     select distinct 'NWBELF', 'Permanent Allowance', A.AllowanceCode,  C.Description
            --         from {{ source('staging','PermanentAllowance')}} A
            --             INNER JOIN {{ source('staging','employee')}} B ON A.EmployeeCode = B.EmployeeCode 
            --             INNER JOIN  {{ source('staging','Allowance')}} C ON A.AllowanceCode = C.AllowanceCode
            --                 WHERE B.TerminationDate IS NULL and A.Enddate is null and A.RateAmount <> '0' ;

                INSERT INTO {{ this }}
                    (BusUnit , Type , DeductionCode , Description )
                        select distinct '{{ var('busunit')}}', 'Permanent Deduction', A.DeductionCode,  C.Description
                            from {{ source('staging','PermanentDeduction')}} A
                                INNER JOIN {{ source('staging','employee')}} B ON A.EmployeeCode = B.EmployeeCode 
                                INNER JOIN  {{ source('staging','Deduction')}} C ON A.DeductionCode = C.DeductionCode
                                    WHERE B.TerminationDate IS NULL and A.Enddate is null and A.RateAmount <> '0' ;

                INSERT INTO {{ this }}
                (BusUnit , Type , DeductionCode , Description )
                    SELECT distinct '{{ var('busunit')}}', 'Loan', LoanReasonCode, LoanReasonCode FROM {{ source('staging','Loan')}} A
                    INNER JOIN {{ source('staging','employee')}} B ON A.EmployeeCode = B.EmployeeCode 
                        WHERE B.TerminationDate IS NULL ;

                UPDATE {{ this }} SET Mapped = '' WHERE Mapped IS NULL;

                UPDATE {{ this }} SET Mapped = 'Does not need to be mapped' WHERE Type = 'Loan';

                UPDATE {{ this }}
                    SET Mapped = 'Mapped' 
                        FROM {{ this }} a INNER JOIN {{ ref('Deductions_EC_SAP')}} B
                            ON A.DeductionCode = B.DeductionCode;
            " 
)
}}

with stg_permanentallowance as (
    select
        *
    from
        {{ source('staging','PermanentAllowance')}}
),
    stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
),
    stg_allowance as (
    select
        *
    from
        {{ source('staging','Allowance')}}
)

select 
    distinct 
   --  cast('NWBELF' as varchar(6)) as BusUnit
   cast('{{ var('busunit')}}' as varchar(6)) as BusUnit
    , cast('Permanent Allowance' as varchar(24)) as Type
    , cast(A.AllowanceCode as varchar(12)) as DeductionCode
    ,  cast(C.Description as varchar(128)) as Description
    ,cast('' as varchar(56)) as Mapped
from 
    stg_permanentallowance A
INNER JOIN 
    stg_employee B 
ON 
    A.EmployeeCode = B.EmployeeCode 
INNER JOIN  
    stg_allowance C 
ON 
    A.AllowanceCode = C.AllowanceCode
WHERE 
    B.TerminationDate IS NULL 
    and 
    A.Enddate is null 
    and 
    A.RateAmount <> '0' 