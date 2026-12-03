# DBM Session 09 — Code First and Initial Migrations

Open EF10InventoryManager.sln in Visual Studio. Set EF10_InventoryManager as the startup project. No database creation SQL is required. Keep Session 07–08 unchanged.

## Before class

- Install the .NET 10 SDK and check SQL Server/SSMS access. You need permission to create a new local database.
- In EF10_InventoryManager/appsettings.json, change YOUR_SERVER to the SQL Server instance shown in SSMS. For a named instance, escape the backslash in JSON (e.g., `localhost\\SQLEXPRESS`). Leave Database=DBM_CodeFirst_MediaInventory unchanged.
- Use local Windows authentication when available. If SQL authentication is necessary, put the complete connection string in an untracked appsettings.Local.json file on your own machine; never submit credentials. TrustServerCertificate=True is for this local lab only.
- In the solution folder run `dotnet tool restore` and `dotnet build`. In the terminal, change to EF10_InventoryManager and run `dotnet ef --version`. The pinned EF tools and provider use 10.0.14, matching the recent Session 07–08 starter.
- Extract this revised starter into a new folder. Confirm that DBM_CodeFirst_MediaInventory does not already exist. If it is already yours from this revised lab, resume. Do not drop or reuse DBM_CodeFirst_Inventory from the earlier two-column lab or any workshop database.

## Work through the codelab

1. TODO 01: Rename Class1.cs to Item.cs. Define Id, Name, Quantity, Description, IsOnSale, PurchasedDate, PurchasePrice and CurrentValue, with constraints from Step 03.
2. TODO 02: In InventoryDbContext.cs, register the Items DbSet. Build.
3. From EF10_InventoryManager, generate the migration:

   ```powershell
   dotnet ef migrations add InitialCreate --project ../EF10_InventoryDBLibrary --startup-project .
   ```

4. Inspect the timestamped migration, Designer and snapshot. Up should create all eight columns: identity key, required text/int/bit and optional bounded text, date and decimals. Down would drop that table. Do not execute Down.
5. Confirm the database name; apply:

   ```powershell
   dotnet ef database update --project ../EF10_InventoryDBLibrary --startup-project .
   ```

6. Refresh SSMS. Run verify-inventory.sql; inspect the Items key in Object Explorer and history. Expect zero items before running the app.
7. TODO 03 and 04: Complete Application.cs after migration. Seed five records with varied quantities, sale flags, dates, text and prices; display all fields including unknown values. Run twice (no duplicates), then add one item independently.
8. Retain your database and solution for Session 10. Submit your complete solution ZIP excluding bin, obj, .vs, appsettings.Local.json and any password-bearing config, with screenshots.

The source starter is adapted from Brian Gorman's Practical Entity Framework Core 10, Activity 3-2, Activity 4-1's richer Item and Activity 5-1's scalar length constraint. Audit inheritance, Notes, SoldDate and relationships are deferred. It deliberately has no existing migration. No application startup code applies migrations or creates a database.
