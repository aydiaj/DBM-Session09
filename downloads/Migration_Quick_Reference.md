# Migration quick reference — Session 09

## From EF10_InventoryManager

    dotnet ef migrations add InitialCreate --project ../EF10_InventoryDBLibrary --startup-project .

This builds and generates the migration and snapshot. It does not apply schema changes.

    dotnet ef database update --project ../EF10_InventoryDBLibrary --startup-project .

This applies pending migrations to the configured database after inspection. Do not point to your earlier workshop database.

| Element | Purpose |
|---|---|
| Up | Forward schema operations |
| Down | Reverse operations; potentially destructive |
| Designer | Metadata describing this migration and its target model |
| ModelSnapshot | Last scaffolded model; EF compares it to the current model to generate the next migration |
| __EFMigrationsHistory | Applied migration IDs and product versions for this database |
| SaveChangesAsync | Writes pending record changes; does not update schema |

Source: Gorman, Practical Entity Framework Core 10, Activities 3-2, 4-1 and 5-1; Microsoft Learn EF Core migrations.
