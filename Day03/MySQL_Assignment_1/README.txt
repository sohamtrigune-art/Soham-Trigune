MYSQL ASSIGNMENT 1 - SOLUTION
================================

Files:
- Assignment_1_MySQL_Solution.sql : Complete executable MySQL Workbench script for Q1-Q15.

How to run in MySQL Workbench:
1. Open MySQL Workbench and connect to your MySQL server.
2. Select File > Open SQL Script.
3. Open Assignment_1_MySQL_Solution.sql.
4. Execute the complete script using the lightning bolt button (or Ctrl+Shift+Enter).
5. In the SCHEMAS panel, refresh and expand mern_web_db.
6. Check the users and departments tables under Tables.
7. The SELECT statements for Q3-Q15 will display their results in the result grid.

Important:
- The script drops and recreates the users and departments tables before inserting data.
  This makes repeated practice runs easier, but existing data in those two tables will be deleted.
- The 10 users are inserted in the order shown in the assignment, so their auto-generated IDs
  will be 1 through 10 on a fresh run.
- is_active is not supplied in the INSERT statement; the DEFAULT TRUE constraint applies.
