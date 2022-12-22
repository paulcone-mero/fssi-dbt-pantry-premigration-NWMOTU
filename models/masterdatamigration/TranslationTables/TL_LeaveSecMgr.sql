--Division

{{
  config(
    post_hook=
            "
            DELETE {{ this }} where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, SF_DeptName, 
            Leave_SecMgr_PG_EmpID, Leave_SecMgr_FirstName, Leave_SecMgr_LastName)
            VALUES 
                ('{{ var('busunit')}}',' NWASHB','Bakery','2705','Kirsty','Ridden') ,
                ('{{ var('busunit')}}', 'NWASHB','Butchery','2513','Michael','Richards') ,
	            ('{{ var('busunit')}}', 'NWASHB','Checkout','3149','Karen','Roberts') ,
	            ('{{ var('busunit')}}', 'NWASHB','Checkout Click and Collect','3355','Michelle','Murray') ,
	            ('{{ var('busunit')}}', 'NWASHB','Flowers & Plants','1619','Kevin','Greenaway') ,
	            ('{{ var('busunit')}}', 'NWASHB','Grocery','2542','Campbell','Bedward-Chapman') ,
	            ('{{ var('busunit')}}', 'NWASHB','Produce','1619','Kevin','Greenaway'),
	            ('{{ var('busunit')}}', 'NWASHB','Service Delicatessen','3126','Raven','Middleton')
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
