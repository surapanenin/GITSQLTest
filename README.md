# GITSQLTest

## SQL Server Table Listing

This project includes a script to connect to SQL Server and list all tables using a connection string from a `.env` file.

### Setup

1. Install Python dependencies:
   ```bash
   pip install -r requirements.txt
   ```

2. Configure your `.env` file with your SQL Server connection string:
   ```
   CONNECTION_STRING=Server=your_server;Database=your_database;User Id=your_username;Password=your_password;TrustServerCertificate=True;
   ```

   **Connection String Format:**
   - Windows Authentication: `Server=server_name;Database=db_name;Trusted_Connection=yes;TrustServerCertificate=True;`
   - SQL Authentication: `Server=server_name;Database=db_name;User Id=username;Password=password;TrustServerCertificate=True;`

### Usage

#### List All Tables
Run the script to list all tables:
```bash
python list_tables.py
```

The script will display all tables grouped by schema.

#### Execute Stored Procedure
To create and test the `sp_select_item_master` stored procedure:

1. Make sure the `t_item_master` table exists in your database
2. Run the execution script:
   ```bash
   python execute_stored_procedure.py
   ```

The script will:
- Check if the `t_item_master` table exists
- Create the stored procedure (drops and recreates if it already exists)
- Execute the stored procedure without parameters to test it
- Display the results

**Manual Execution:**
You can also execute the stored procedure manually in SQL Server Management Studio:
```sql
-- Execute without parameters (all records)
EXEC sp_select_item_master;

-- Execute with item_id filter
EXEC sp_select_item_master @item_id = 1;

-- Execute with item_code filter
EXEC sp_select_item_master @item_code = 'ABC';

-- Execute with both filters
EXEC sp_select_item_master @item_id = 1, @item_code = 'ABC';
```