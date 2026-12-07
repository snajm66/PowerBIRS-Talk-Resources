-- Primary keys and unique constraints
SELECT
    t.name AS TableName,
    kc.name AS ConstraintName,
    kc.type_desc AS ConstraintType
FROM sys.key_constraints kc
INNER JOIN sys.tables t
    ON kc.parent_object_id = t.object_id
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE s.name = 'dw'
ORDER BY t.name, kc.type_desc;
GO

-- Foreign key relationships
SELECT
    OBJECT_NAME(fk.parent_object_id) AS FactTable,
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.referenced_object_id) AS DimensionTable
FROM sys.foreign_keys fk
INNER JOIN sys.tables t
    ON fk.parent_object_id = t.object_id
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE s.name = 'dw'
ORDER BY FactTable, DimensionTable;
GO

-- Indexes
SELECT
    t.name AS TableName,
    i.name AS IndexName,
    i.type_desc AS IndexType
FROM sys.indexes i
INNER JOIN sys.tables t
    ON i.object_id = t.object_id
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE s.name = 'dw'
  AND i.name IS NOT NULL
ORDER BY t.name, i.name;
GO