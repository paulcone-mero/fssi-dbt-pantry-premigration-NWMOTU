-- 31/05/2023 (AB) #8841 - include business unit it select statement
-- Leave Second Manager

{{
  config(
    post_hook=
            "
            DELETE {{ this }} where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} 
                (BusUnit, BusUnitName, SF_DeptName, Leave_SecMgr_PG_EmpID, Leave_SecMgr_FirstName, Leave_SecMgr_LastName )
            VALUES 
                ('{{ var('busunit')}}', 'NWHOKI','Seafood','1265','Jordan','McLaren') ,
           	    ('{{ var('busunit')}}', 'NWHOKI','Service Delicatessen','1265','Jordan','McLaren'),
	            ('{{ var('busunit')}}', 'NWHOKI','Checkout','1439','Ngahuia','Maffey'), 
	            ('{{ var('busunit')}}', 'NWHOKI','Bakery','8056','Craig','Sutherland')
                ;

            UPDATE {{ this }} 
                SET SF_DeptCode = '', SF_DeptName = '', Leave_SecMgr_SF_UserID = ''
                ;

            UPDATE {{ this }} 
            	SET SF_DeptCode = B.SF_DeptCode
		            FROM {{ this }} A INNER JOIN {{ ref('ex_Department')}} B
		            ON A.SF_DeptName = B.SF_DeptName
                    WHERE BusUnit = '{{ var('busunit')}}'; --#8841
                ;

            UPDATE {{ this }} 
	            SET PG_DeptCode = B.DepartmentCode
		        FROM {{ this }}  A 
		        INNER JOIN {{ source('staging','employee')}} B ON A.Leave_SecMgr_PG_EmpID = B.EmployeeCode
                WHERE BusUnit = '{{ var('busunit')}}'; --#8841
		        ;

            UPDATE {{ this }} 
            	SET PG_DeptName = B.Description
		        FROM {{ this }} A 
		        INNER JOIN {{ source('staging','Department')}} B ON A.PG_DeptCode = B.DepartmentCode
                WHERE BusUnit = '{{ var('busunit')}}'; --#8841
                ;

           	UPDATE {{ this }} 
        		SET PG_DeptName = 'Service Delicatessen' WHERE PG_DeptName = 'Delicatessen'
                ;

            UPDATE {{ this }} SET Leave_SecMgr_SF_UserID = '' WHERE BusUnit = '{{ var('busunit')}}'; --#8841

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
-- WHERE 
--     BusUNIT IN ( '{{ var('busunit')}}')
	--order by BusUnitName;