with test_stg_audit1 as (
    select
        *
    from
        {{ ref('Dbt_Assert_Audit_Table') }}
),
test_stg_audit2 as (
    select
        *
    from
        {{ ref('Assert_Test_Tables_Migration_Mapping') }}
)
SELECT
    schemaName,
    TableName
FROM
    test_stg_audit2
where
    SchemaName = '{{ var('schema_name')}}'
    and TableName not in (
        SELECT
            tablename
        from
            test_stg_audit1
        where
            SchemaName = '{{ var('schema_name')}}'
    )