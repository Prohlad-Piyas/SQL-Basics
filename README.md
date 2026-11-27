# Oracle SQL Basics

This script introduces Oracle SQL from table creation through joins, grouping, and subqueries. It creates three `basic_` tables and inserts sample student, course, and enrollment data.

## Run the script

Use an Oracle database and connect with Oracle SQL Developer or SQL*Plus. In SQL Developer, open `oracle_sql_basics.sql` and choose **Run Script** (F5). In SQL*Plus, connect to your schema and run:

```sql
@oracle_sql_basics.sql
```

Run the script once in a fresh learning schema. It creates tables named `basic_students`, `basic_courses`, and `basic_enrollments`; the script does not drop existing tables. The last exercise updates one sample student's city and deletes one sample enrollment.

## What to notice

- `CREATE TABLE`, data types, `PRIMARY KEY`, `NOT NULL`, `UNIQUE`, `CHECK`, and `DEFAULT` define tables and protect data.
- `INSERT`, `UPDATE`, and `DELETE` change rows. `COMMIT` saves those changes.
- `SELECT`, `WHERE`, `LIKE`, `DISTINCT`, and `ORDER BY` retrieve and filter data.
- `COUNT` and `AVG` are aggregate functions. `GROUP BY` forms groups and `HAVING` filters those groups.
- `JOIN` combines related rows; `LEFT JOIN` keeps every row from its left table.
- A subquery can calculate a value, such as the overall average, for an outer query.
- `CASE` returns a value based on conditions.

The sample table and column names are prefixed with `basic_` to distinguish them from other schema objects.
