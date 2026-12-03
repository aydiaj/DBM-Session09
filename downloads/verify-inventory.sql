-- Read-only. Run only after applying InitialCreate.
USE DBM_CodeFirst_MediaInventory;
GO
SELECT DB_NAME() AS CurrentDatabase;
SELECT c.name AS ColumnName, t.name AS SqlType,
       CASE WHEN t.name = 'nvarchar' AND c.max_length > 0
            THEN c.max_length / 2 ELSE c.max_length END AS MaxLength,
       c.precision AS [Precision], c.scale AS [Scale],
       c.is_nullable AS IsNullable, c.is_identity AS IsIdentity
FROM sys.columns AS c
JOIN sys.types AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID('dbo.Items')
ORDER BY c.column_id;
SELECT i.name AS PrimaryKey, c.name AS KeyColumn
FROM sys.indexes AS i
JOIN sys.index_columns AS ic ON ic.object_id = i.object_id AND ic.index_id = i.index_id
JOIN sys.columns AS c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
WHERE i.object_id = OBJECT_ID('dbo.Items') AND i.is_primary_key = 1
ORDER BY ic.key_ordinal;
SELECT MigrationId, ProductVersion FROM dbo.__EFMigrationsHistory ORDER BY MigrationId;
SELECT Id, Name, Quantity, Description, IsOnSale, PurchasedDate,
       PurchasePrice, CurrentValue
FROM dbo.Items ORDER BY Name;
SELECT COUNT(*) AS ItemCount FROM dbo.Items;
