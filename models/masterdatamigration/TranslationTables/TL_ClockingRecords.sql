--Clocking Records

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }}
                (BusUnit, BusUnitName, PG_EmpID_Clock, PG_EmpID_Exec, FirstName, LastName)
                VALUES ('{{ var('busunit')}}', 'NWBELF', '000669', '','Bulk Foods', 'Tracey Holman'),
                        ('{{ var('busunit')}}', 'NWBELF', '000670','', 'Bulk Foods', 'Rachelle Cox'),
                        ('{{ var('busunit')}}', 'NWBELF', '000672', '','Bulk Foods', 'Jessica'),
                        ('{{ var('busunit')}}', 'NWBELF', '000680', '','Bulk Foods', 'Maria'),
                        ('{{ var('busunit')}}', 'NWBELF', '000803', '','Kings Security', 'Spare'),
                        ('{{ var('busunit')}}', 'NWBELF', '000808', '','Kings Security', 'Zack'),
                        ('{{ var('busunit')}}', 'NWBELF', '000920', '','Kings Security', 'Luke'),
                        ('{{ var('busunit')}}', 'NWBELF', '000925', '','Kings Security', 'Alison '),
                        ('{{ var('busunit')}}', 'NWBELF', '000930', '','Kings Security', 'Spare'),
                        ('{{ var('busunit')}}', 'NWBELF', '00806', '','Kings Security', 'Mitch'),
                        ('{{ var('busunit')}}', 'NWBELF', '015801', '','Kings Security', 'Spare'),
                        ('{{ var('busunit')}}', 'NWBELF', '015804', '','Kings Security', 'Felipe'),
                        ('{{ var('busunit')}}', 'NWBELF', '015806', '','Kings Security', 'Dahrel'),
                        ('{{ var('busunit')}}', 'NWBELF', '015807', '','Kings  Security', 'Lisa'),
                        ('{{ var('busunit')}}', 'NWBELF', '015817', '','Kings  Security', 'Aidan'),
                        ('{{ var('busunit')}}', 'NWBELF', '015888', '','Kings Security', 'Spare'),
                        ('{{ var('busunit')}}', 'NWBELF', '027110', '','King Security Spare', 'NULL')
                    ;
            " 
)
}}

with stg_tl_clockingrecords as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

SELECT 
     * 
FROM 
    stg_tl_clockingrecords
-- WHERE 
--     BusUnit = '{{ var('busunit')}}'