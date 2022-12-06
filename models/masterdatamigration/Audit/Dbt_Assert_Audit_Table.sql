 --incremental
{{
    config(
        materialized='incremental', enabled = true
    )
}}
 
 {{
  config(
    post_hook=
            "           
            DECLARE @TABLENAME NVARCHAR(250)
            DECLARE @SQL NVARCHAR(2000)
            DECLARE @schema_name NVARCHAR(2000)
            DECLARE @Market NVARCHAR(100)
            DECLARE @SrcDatabaseName NVARCHAR(100)

            SET @schema_name = '{{ var('schema_name')}}'
            PRINT @schema_name

            SET @Market = '{{ var('DM_PG_StoreID')}}'
            PRINT @Market

            SET @SrcDatabaseName = '{{ var('PG_DATABASEName')}}'
            PRINT @SrcDatabaseName

            DECLARE db_cursor1 CURSOR FOR 
            SELECT name 
            FROM SYS.TABLES WHERE NAME LIKE 'ASSERT%'
            AND schema_id = (SELECT SCHEMA_ID FROM SYS.SCHEMAS WHERE NAME = @schema_name);

            OPEN db_cursor1  
            FETCH NEXT FROM db_cursor1 INTO @TABLENAME  

            WHILE @@FETCH_STATUS = 0  
            BEGIN 

            SET @SQL = 'INSERT INTO {{ this }} SELECT '+ '''' + @Market + '''' +',' + '''' + @SrcDatabaseName + '''' +',' + '''' + @schema_name + '''' +',' + ''''+ @TABLENAME+ '''' + ', COUNT(*), GETDATE() FROM ' + @schema_name +'.' + @TABLENAME+';'

            EXEC (@SQL)
            PRINT @SQL


            FETCH NEXT FROM db_cursor1 INTO @TABLENAME 

            END 

            CLOSE db_cursor1  
            DEALLOCATE db_cursor1 ;

            DELETE {{ this }} where RunDate is null;
            " 
)
}}

with final as (
SELECT 
cast('' as varchar(100)) as Market,
cast('' as varchar(100)) as SrcDatabaseName,
cast('' as varchar(50)) as SchemaName,
cast('' as varchar(250)) as TableName,
cast(0 as int) as RecordCount,
cast(null as datetime) as RunDate
)

SELECT 
*
FROM final