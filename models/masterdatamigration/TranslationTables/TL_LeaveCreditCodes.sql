
{{
  config(
    post_hook=
            "

             DELETE  {{ this }} ;

                INSERT INTO  {{ this }} ( PG_LeaveCreditCode, PG_AllowanceCode)
                    VALUES('01.NEW YEAR','684')
                    , ('01.NEWYEAR','684')
                    , ('02.DAY AFTER','685')
                    , ('03.WAITANGI','686')
                    , ('04.GOODFRI','687')
                    , (	'05.EASTERMON','688') 
                    , ( '06.ANZAC' ,'689')
                    , ( '06ANZAC', '689')
                    , ( '07.QBDAY' , '690')
                    , ( '08.LABOUR','691')
                    , ( '09.CHRISTMAS', '692')
                    , ( '10.BOXING' , '693') 
                    , ( '12.EASTERSUN', '668')
                    , ( '12.MATARIKI', '709')
                    , ( '21.SOUTH' , '694')
                    , ( '22.NELSON' , '694')
                    , ( '23.OTAGO' , '694')
                    , ( '24.STHCANTY' , '694')
                    , ( '25.MARLB', '694')
                    , ( '25.CANTERBUR', '694')
                    , ( '26.CANTERBUR','694')
                    , ( '27.WESTLAND' , '694')
                    , ( '30.QEII','662')
                    , ( '40.SERV','3050')
                    , ( 'LIEUHOURS', '210');
            " 
)
}}


with stg_tl_leavecreditcodes as (
    select
        *
    from
        {{ source('masterdatamigration','TL_LeaveCreditCodes') }}
)

SELECT 
    * 
FROM 
    stg_tl_leavecreditcodes

