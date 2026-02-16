-- 29/04/2023 (AB) #8891 - resolve truncation error when trying to load this table
{{
  config(
    post_hook=
            "
             BULK INSERT {{ this }} FROM 
                        {%- if  target.name == 'test' -%} 'D:\Data\DataMigration\SAP_Extracts\TST\TST_WorkSchedules.csv' 
                        {%- elif target.name == 'prod'  -%} 'D:\Data\DataMigration\SAP_Extracts\PRD\PRD_WorkSchedules.csv'
                        {%- endif -%}  
              WITH
                          (	
                              FIRSTROW = 3
                              ,FIELDTERMINATOR = ','
                              ,ROWTERMINATOR = '\n'
                          );

              DELETE {{ this }}
              where  COL_A = '1';
            "
)
}}

with statements as (
SELECT
    cast('1' as varchar(100)) as COL_A,
    cast(NULL as varchar(73)) as COL_B,
    cast(NULL as varchar(256)) as WSdefault,
    cast(NULL as varchar(256)) as Name_GB,
    cast(NULL as varchar(256)) as Name_EN,
    cast(NULL as int) as COL_F,
    cast(NULL as varchar(16)) as StartDate,
    cast(NULL as varchar(16)) as COL_H,
    cast(NULL as varchar(16)) as COL_I,
    cast(NULL as varchar(16)) as COL_J,
    cast(NULL as int) as COL_K,
    cast(NULL as float) as COL_L,
    cast(NULL as float) as COL_M,
    cast(NULL as float) as COL_N,
    cast(NULL as float) as COL_O,
    cast(NULL as float) as COL_P,
    cast(NULL as varchar(16)) as COL_Q,
    cast(NULL as varchar(31)) as COL_R,
    cast(NULL as int) as COL_S,
    cast(NULL as varchar(16)) as COL_T,
    cast(NULL as varchar(16)) as WSExtCode,
    cast(NULL as varchar(16)) as COL_V,
    cast(NULL as varchar(16)) as COL_W,
    cast(NULL as int) as COL_X,
    cast(NULL as varchar(16)) as COL_Y,
    cast(NULL as varchar(16)) as COL_Z,
    cast(NULL as int) as COL_AA,
    cast(NULL as varchar(16)) as COL_AB,
    -- #8891 - uncomment the following lines
    cast(NULL as int) as COL_AC,
    cast(NULL as int) as COL_AD,
    cast(NULL as int) as COL_AE,
    cast(NULL as int) as COL_AF,
    cast(NULL as int) as COL_AG,
    cast(NULL as int) as COL_AH,
    cast(NULL as int) as COL_AI,
    cast(NULL as varchar(16)) as COL_AJ ,
    cast(NULL as varchar(16)) as COL_AK
)

SELECT *
FROM statements
