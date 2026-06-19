# Microsoft SQL Server (MSSQL) Troubleshooting Guide

This troubleshooting guide contains common issues and fixes pertaining to the use of **SQL Server Management Studio (SSMS)** and **Microsoft SQL Server**.

---

## Unable to Import/Export CSV via SSMS

In the event of an error when using SSMS's import wizard, database tables can be created and populated using the provided `.sql` files. The following details two methods for manually creating and populating the tables.

### Execute .sql File via SSMS Query Editor

Each activity will contain `schema.sql` (or `mssql-schema.sql`) files that can be used to create the database tables. The tables can then be populated using SSMS's **Import Flat File** wizard and the CSV files provided. If the wizard fails, a `seed.sql` file (if provided) can be run manually to insert the data.

**Steps:**

1. Open SSMS and connect to your SQL Server instance.
2. In **Object Explorer**, right-click the target database and select **New Query**.
3. Open the `.sql` file via **File → Open → File…** or paste its contents into the query editor.
4. Click **Execute** (or press `F5`) to run the script.

> **Note:** Always run `mssql-schema.sql` **before** any seed/data file to ensure tables are created before data is inserted.

---

### Import CSV Using SSMS Import Flat File Wizard

SQL Server Management Studio provides a guided wizard to import CSV data directly into a table.

**Steps:**

1. In **Object Explorer**, right-click the target database.
2. Select **Tasks → Import Flat File…**
3. Browse to the CSV file and follow the wizard prompts.
4. Review the column mappings and data type suggestions before finishing.

> **Tip:** If the wizard misdetects data types, adjust them in the **Modify Columns** step of the wizard before completing the import.

---

### Execute .sql File via sqlcmd CLI

SQL Server provides the **sqlcmd** command-line utility to connect to SQL Server instances and execute `.sql` files. This method is often more reliable for large files.

**Set the PATH (if needed):**

Verify `sqlcmd` is accessible. If not, add the SQL Server tools folder to your `PATH`:

* **Windows:**
  ```
  SET PATH="%PATH%;C:\Program Files\Microsoft SQL Server\Client SDK\ODBC\170\Tools\Binn"
  ```

**Run a .sql file with sqlcmd:**

Navigate to the folder containing the `.sql` file and run:

```
sqlcmd -S localhost -U sa -P <your_password> -d <database_name> -i schema.sql
```

| Flag | Description |
|------|-------------|
| `-S` | SQL Server instance name (e.g., `localhost`, `localhost\SQLEXPRESS`) |
| `-U` | SQL Server login username |
| `-P` | Password for the login |
| `-d` | Target database name |
| `-i` | Path to the `.sql` input file |

**Using Windows Authentication (no username/password needed):**

```
sqlcmd -S localhost -E -d <database_name> -i schema.sql
```

> **Note:** If you are using **SQL Server Express**, your instance name is typically `localhost\SQLEXPRESS` instead of `localhost`.

---

### SQLAlchemy, pyodbc, and Pandas DataFrames

Data can also be written from a Pandas DataFrame directly to a SQL Server table using the built-in `to_sql` function. To connect to SQL Server, the libraries **`sqlalchemy`** and **`pyodbc`** are required:

- `sqlalchemy` acts as the connection manager.
- `pyodbc` provides the SQL Server ODBC drivers.

#### Install Required Libraries

Install into your Anaconda/Python environment:

```bash
pip install sqlalchemy pyodbc
```

or with conda:

```bash
conda install -c anaconda sqlalchemy pyodbc
```

> **Note:** You must also have the **Microsoft ODBC Driver for SQL Server** installed on your machine.
> Download it from: https://learn.microsoft.com/en-us/sql/connect/odbc/download-odbc-driver-for-sql-server

---

#### Read a CSV into a Pandas DataFrame

```python
import pandas as pd

df = pd.read_csv("data.csv")
```

---

#### Connect to SQL Server

SQL Server connection strings use the following format:

```
mssql+pyodbc://<username>:<password>@<server>/<database>?driver=ODBC+Driver+17+for+SQL+Server
```

**Example — SQL Server Authentication:**

```python
from sqlalchemy import create_engine

engine = create_engine(
    "mssql+pyodbc://sa:mypassword@localhost/animals_db"
    "?driver=ODBC+Driver+17+for+SQL+Server"
)
```

**Example — Windows Authentication (trusted connection, no username/password):**

```python
from sqlalchemy import create_engine

engine = create_engine(
    "mssql+pyodbc://@localhost/animals_db"
    "?driver=ODBC+Driver+17+for+SQL+Server&trusted_connection=yes"
)
```

---

#### Write a DataFrame to SQL Server

Use the `to_sql` function to write DataFrame contents to a SQL Server table:

```python
df.to_sql(
    name="bird_song",       # Name of the SQL table
    con=engine,             # SQLAlchemy engine
    if_exists="replace",    # 'fail' | 'replace' | 'append'
    index=False             # Do not write the DataFrame index as a column
)
```

**`if_exists` options:**

| Value | Behavior |
|-------|----------|
| `fail` | Raise a `ValueError` if the table already exists |
| `replace` | Drop the table and recreate it before inserting |
| `append` | Insert new rows into the existing table |

---

#### Read Back from SQL Server into a DataFrame

Use `read_sql_query` to query SQL Server and load results into a DataFrame:

```python
df_result = pd.read_sql_query("SELECT * FROM bird_song", con=engine)
print(df_result.head())
```

---

## Common SSMS / SQL Server Errors

### "Login failed for user"

- Check that your username and password are correct.
- Ensure **SQL Server Authentication** is enabled:
  - Right-click the server in Object Explorer → **Properties → Security**.
  - Set **Server authentication** to **SQL Server and Windows Authentication mode**.
  - Restart the SQL Server service after changing this setting.

### "Cannot connect to localhost"

- Verify the SQL Server service is running:
  - Open **SQL Server Configuration Manager** → **SQL Server Services**.
  - Ensure **SQL Server (MSSQLSERVER)** or **SQL Server (SQLEXPRESS)** shows **Running**.
- If using SQL Server Express, connect using `localhost\SQLEXPRESS` instead of `localhost`.

### "The transaction log for database is full"

- Run the following to shrink the log (use in development only):
  ```sql
  USE <database_name>;
  DBCC SHRINKFILE (N'<database_name>_log', 1);
  ```

### "Object name already exists" when running schema

- The schema script attempts to create a table or object that already exists.
- The `mssql-schema.sql` files use `DROP TABLE IF EXISTS` before each `CREATE TABLE` to handle this automatically.
- If running a custom script, add `DROP TABLE IF EXISTS dbo.<table_name>;` before each `CREATE TABLE`.

### "Invalid column name" or "Invalid object name"

- Ensure you are connected to the correct database. Check the database selector at the top of the SSMS query editor.
- Use `USE <database_name>;` at the top of your script to explicitly set the database context.

### IDENTITY / Auto-increment Issues

- SQL Server uses `IDENTITY(1,1)` for auto-incrementing columns (replaces `SERIAL` or `SEQUENCE` from other databases).
- If inserting explicit values into an `IDENTITY` column:
  ```sql
  SET IDENTITY_INSERT dbo.<table_name> ON;
  -- ... your INSERT statements ...
  SET IDENTITY_INSERT dbo.<table_name> OFF;
  ```

---

## T-SQL Quick Reference

| Feature | T-SQL Syntax |
|---|---|
| Auto-increment column | `INT IDENTITY(1,1)` |
| True / False | `BIT` (1 = true, 0 = false) |
| Large text | `NVARCHAR(MAX)` |
| Variable-length string | `NVARCHAR(n)` |
| Binary data | `VARBINARY(MAX)` |
| Date and time | `DATETIME2` |
| Current timestamp default | `DEFAULT GETDATE()` |
| Enumerated values | `NVARCHAR(n)` + `CHECK` constraint |
| Case-insensitive search | `LIKE` (case-insensitive by default with most collations) |
| String concatenation | `+` |
| Limit rows | `TOP n` |
| Paginate results | `OFFSET n ROWS FETCH NEXT m ROWS ONLY` |
| CLI import command | `sqlcmd -S localhost -U sa -P pw -d db -i file.sql` |
| GUI client | SQL Server Management Studio (SSMS) |
