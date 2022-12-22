-- Leave Second Manager

{{
  config(
    post_hook=
            "
            DELETE {{ this }} where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, SF_DeptName, Leave_SecMgr_PG_EmpID, Leave_SecMgr_FirstName, Leave_SecMgr_LastName)
                SELECT * FROM TL_LeaveSecMgr_Src
                ;

            UPDATE {{ this }} 
                SET SF_DeptCode = '', SF_DeptName = '', Leave_SecMgr_SF_UserID = ''
                ;

            UPDATE {{ this }} 
            	SET SF_DeptCode = B.SF_DeptCode
		            FROM {{ this }} A INNER JOIN {{ ref('ex_Department')}} B
		            ON A.SF_DeptName = B.SF_DeptName
                ;


            UPDATE {{ this }} 
	            SET PG_DeptCode = B.DepartmentCode
		        FROM {{ this }}  A 
		        INNER JOIN {{ source('staging','employee')}} B ON A.Leave_SecMgr_PG_EmpID = B.EmployeeCode
		        ;

            UPDATE {{ this }} 
            	SET PG_DeptName = B.Description
		        FROM {{ this }} A 
		        INNER JOIN {{ source('staging','Department')}} B ON A.PG_DeptCode = B.DepartmentCode
                ;

           	UPDATE {{ this }} 
        		SET PG_DeptName = 'Service Delicatessen' WHERE PG_DeptName = 'Delicatessen'
                ;


            " 
)
}}

with stg_tl_leavesecmgr as (
    select
        *
    from
        {{ source('masterdatamigration','TL_LeaveSecMgr') }}
)

SELECT 
    * 
FROM 
    stg_tl_leavesecmgr
-- where 
--     BusUnit = '{{ var('busunit')}}'
