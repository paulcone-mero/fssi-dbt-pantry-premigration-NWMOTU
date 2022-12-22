-- 1. Extract departments associated with current employees
{{
  config(
    post_hook=
    
            "
            -- Extract departments associated with Proportional Costing

            INSERT into {{ this }} 
            (PGDeptCode, PGDeptDesc, PGCostCentreCode, SAPDeptCode , Store_Dept, SAPCostCentreCode, SAPDeptDesc, SFDeptCode)
            SELECT distinct  substring(A.CostCentreCode,5,3) as DepartmentCode, C.Description, A.CostCentreCode,'','','','',''
                FROM {{ source('staging','PermanentProportionalCosting')}} A 
                    inner JOIN {{ source('staging','employee')}} B ON A.EmployeeCode = B.EmployeeCode 
                    left JOIN {{ this }} D on a.costcentrecode = d.pgCostcentreCode
                    INNER JOIN {{ source('staging','CostCentre')}} C ON A.CostCentreCode = C.CostCentreCode
                where B.TerminationDate IS NULL and d.PGCostCentreCode is null;

            -- Update with SAP Information using PG-SAP Mapping table

            UPDATE {{ this }}
            SET Store_Dept = concat('{{ var('busunit')}}',A.SAPDeptCode)  
                , SAPDeptCode = A.SAPDeptCode
                , SAPDeptDesc = A.SAPDeptDesc
                FROM {{ this }} INNER JOIN {{ source('masterdatamigration','PGSAPdept')}} A
                ON {{ this }}.PGDeptCode = A.PGDeptCode
                WHERE Store_Dept = '';
            
            -- Set the SAP cost centre code

            UPDATE {{ this }}
	        SET SAPCostCentreCode = CONCAT(SUBSTRING(Store_Dept,1,4),'000',SUBSTRING(Store_Dept,1,4),SAPDeptCode);

            UPDATE {{ this }} 
            SET SAPCostCentreCode = B.SF_CCCode, 
                SAPDeptDesc = B.SF_CCdesc
                    FROM {{ this }} A INNER JOIN {{ ref('TL_CostCentreCodes')}} B ON A.PGCostCentreCode = B.PG_CCCode
                        WHERE A.SAPCostCentreCode = '000' AND SUBSTRING (A.PGCostCentreCode,1,4) = '{{ var('busunit')}}';

            UPDATE {{ this }} 
            SET SAPDeptCode = SUBSTRING(SAPCostCentreCode,12,3),
                Store_Dept = CONCAT (SUBSTRING(SAPCostCentreCode,1,4),SUBSTRING(SAPCostCentreCode,12,3))
                    FROM {{ this }} A INNER JOIN {{ ref('TL_CostCentreCodes')}} B ON A.PGCostCentreCode = B.PG_CCCode
                        WHERE A.SAPCostCentreCode <> '' AND SAPDeptCode = '' ;

            --Manual Update

            UPDATE {{ this }}
            SET SFDeptCode = B.DeptCode
                FROM {{ this }} A
                INNER JOIN {{ ref('Department_Src')}} B ON SUBSTRING(A.SAPDeptDesc,1,10) = SUBSTRING(B.DeptName,1,10)
                WHERE B.BusUnit = '{{ var('busunit')}}'
                ;
            
            UPDATE {{ this }}
            SET SFDeptCode = B.DeptCode
                FROM {{ this }} A
                INNER JOIN {{ ref('Department_Src')}} B ON SUBSTRING(A.SAPDeptDesc,1,4) = SUBSTRING(B.DeptName,1,4)
                WHERE B.BusUnit = '{{ var('busunit')}}'
                AND SFDeptCode = ''
                ;

            -- UPDATE {{ this }} SET SFDeptCode = '90000473' WHERE SAPDeptDesc like '%Administration%';
            -- UPDATE {{ this }} SET SFDeptCode = '90000474' WHERE SAPDeptDesc = 'Bakery';
            -- UPDATE {{ this }} SET SFDeptCode = '90000475' WHERE SAPDeptDesc = 'Beer';
            -- UPDATE {{ this }} SET SFDeptCode = '90000476' WHERE SAPDeptDesc = 'Butchery';
            -- UPDATE {{ this }} SET SFDeptCode = '90000477' WHERE SAPDeptDesc = 'Checkout';
            -- UPDATE {{ this }} SET SFDeptCode = '90000478' WHERE SAPDeptDesc = 'Checkout Click and Collect';
            -- UPDATE {{ this }} SET SFDeptCode = '90000479' WHERE SAPDeptDesc = 'Dairy';
            -- UPDATE {{ this }} SET SFDeptCode = '90000480' WHERE SAPDeptDesc = 'General Merchandise';
            -- UPDATE {{ this }} SET SFDeptCode = '90000481' WHERE SAPDeptDesc = 'Grocery';
            -- UPDATE {{ this }} SET SFDeptCode = '90000482' WHERE SAPDeptDesc = 'Lotto';
            -- UPDATE {{ this }} SET SFDeptCode = '90000483' WHERE SAPDeptDesc = 'Produce';
            -- UPDATE {{ this }} SET SFDeptCode = '90000484' WHERE SAPDeptDesc = 'Service Delicatessen';
            -- UPDATE {{ this }} SET SFDeptCode = '90000485' WHERE SAPDeptDesc = 'Wine';
            -- UPDATE {{ this }} SET SFDeptCode = '90000486' WHERE SAPDeptDesc = 'Working Proprietors';
            UPDATE {{ this }} SET PGCostCentreCode = '' WHERE PGCostCentreCode IS NULL;

            -- Changed the update to parameterise the storeno for the update Departments 030 and 031 #5653

            UPDATE {{ this }} SET Store_Dept = '{{ var('busunit')}}'+'099', SAPCostCentreCode = '{{ var('busunit')}}'+'000'+'{{ var('busunit')}}'+'099' WHERE SAPDeptCode = '030';
            UPDATE {{ this }} SET Store_Dept = '{{ var('busunit')}}'+'099', SAPCostCentreCode = '{{ var('busunit')}}'+'000'+'{{ var('busunit')}}'+'099' WHERE SAPDeptCode = '031';

            -- Check for duplicate descriptions eg. Administration / Administrations

            UPDATE {{ this }} SET SAPDeptDesc = 'Administration' WHERE SAPDeptDesc = 'Administrations';

            " 
)
}}

with stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
),
    stg_department as (
    select
        *
    from
        {{ source('staging','Department')}}
)

SELECT 
    E.DepartmentCode as PGDeptCode
    , D.Description as PGDeptDesc
    , D.CostCentreCode as PGCostCentreCode
    ,cast('' as varchar(12)) as SAPDeptCode
    ,cast('' as varchar(7)) as Store_Dept
    ,cast('' as varchar(16)) as SAPCostCentreCode
    ,cast('' as varchar(30)) as SAPDeptDesc
    ,cast('' as varchar(8)) as SFDeptCode
FROM 
    stg_employee E 
INNER JOIN 
    stg_department D 
ON 
    E.DepartmentCode = D.DepartmentCode
WHERE 
    E.TerminationDate IS NULL
	AND 
    NOT EXISTS
	    (
            SELECT 
                PG_EmpID_Clock 
            FROM 
                {{ ref('TL_ClockingRecords') }} TL
			WHERE 
                E.EmployeeCode =TL.PG_EmpID_Clock AND BusUnit = '{{ var('busunit')}}' )
			GROUP BY 
                E.DepartmentCode, D.Description, D.CostCentreCode
