   --Address

{{
  config(
    post_hook=
            " 
    DELETE  {{ this }} ;
------------------------------------------------------------------------------ 

INSERT INTO  {{ this }} (PG_AllowanceCode, PG_Description, SF_SubType, SF_Description)
	VALUES ('ACN.H','Acc Non Work - ESS','3433','ACC Subs Weeks NWR')
		 , ('ANNL','Annual Leave','3000','Annual Leave')
		 , ('ANY','Day After NYD','3050','Alternative Days <12 mths')
		 , ('ANZAC','ANZAC Day','3050','Alternative Days <12 mths')
		 , ('BIRT','Birthday','3110','Birthday Allowance')
		 , ('BOX','Boxing Day','3050','Alternative Days <12 mths')
		 , ('BR.H','Bereavement Leave - ESS','3101','Bereavement Leave')
		 , ('CANTY','Canterbury  Anniversary','3050','Alternative Days <12 mths')
		 , ('DILNR', 'Non Rostered Lieu Taken','3040','Time off in Lieu')
		 , ('DILSNR', 'Non Rostered Lieu For Sick','3041','Time off in Lieu for Sick')
		 , ('EMON','Easter Monday','3050','Alternative Days <12 mths')
		 , ('GFRID','Good Friday','3050','Alternative Days <12 mths')
		 , ('HP','Annual Leave Paid','3000','Annual Leave')
		 , ('HPS','Holiday Paid For Sick','3021','Annual Leave for sick')
		 , ('HP-STOP','Annual Leave Paid in Advance','3000','Annual Leave')
		 , ('LAB','Labour Day','3050','Alternative Days <12 mths')
		 , ('LO','Long Service','3030','Long Service Leave')
		 , ('LWOP-HRSS','Leave without Pay - ESS	','3502','Leave without Pay')
		 , ('MRKI','Matariki','3050','Alternative Days <12 mths')
		 , ('NELS','Nelson Anniversary','3050','Alternative Days <12 mths')
		 , ('NYD','New Years Day','3050','Alternative Days <12 mths')
		 , ('OTAG','Otago Anniversary','3050','Alternative Days <12 mths')
		 , ('QBD','Queens Birthday','3050','Alternative Days <12 mths')
		 , ('QEII','QEII','3050','Alternative Days <12 mths')
		 , ('REG','Regional Ann AH Paid','3050','Alternative Days <12 mths')
		 , ('SICK','Sick Leave - Full Day','3020','Sick Leave')
		 , ('SOU','Southland Anniversarys','3050','Alternative Days <12 mths')
		 , ('SP','Sick Lve No Entitlement - ESS','3020','Sick Leave')
		 , ('SN.H','Sick Leave Paid Weekly','3020','Sick Leave')
		 , ('SSP','Salaried Sick Leave Paid','3020','Sick Leave')
		 , ('WAIT', 'Waitangi Day','3050','Alternative Days <12 mths')
		 , ('XMAS', 'Christmas Day','3050','Alternative Days <12 mths')
		 , ('UL.H', 'Unpaid Leave ESS','3502','Leave Without Pay')
		 , ('ULEV', 'Unpaid Leave','3502','Leave Without Pay')
		 ;

INSERT INTO  {{ this }} (PG_AllowanceCode, PG_Description, SF_SubType, SF_Description)
	VALUES ('ACN.H','Acc Non Work - ESS','3433','ACC Subs Weeks NWR');
    
    
            " 
)
}}

    with stg_tl_absencecodes as (
        select
            *
        from
            {{ source('masterdatamigration','TL_AbsenceCodes') }}
    )

    select
        *
    from
        stg_tl_absencecodes