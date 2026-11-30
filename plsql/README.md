# Phase V — PL/SQL Design Questions

1. **Which business problem does each of your procedures and functions solve, and why should that logic live in the database?**
   *Procedures* handle data changes like adding a new order or assigning a worker. *Functions* calculate material costs and validate phone numbers. This logic belongs in the database to ensure data integrity across any application (like an APEX front-end) and to prevent duplicate or invalid data at the source.
2. **How will your code keep working if the data type or size of a column changes later?**
   We use `%TYPE` and `%ROWTYPE` attributes (e.g., `v_phone customers.phone%TYPE`) instead of hardcoding `VARCHAR2` or `NUMBER` sizes.
3. **Which values in your code might change in the future, and how will you avoid writing them directly into the code?**
   Values like the 50% deposit rate or standard transport costs might change. We avoid hardcoding them by using constants in a package or storing them in a configuration table.
4. **Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?**
   We handle `NO_DATA_FOUND` (when an order ID doesn't exist) and `DUP_VAL_ON_INDEX` (when inserting a duplicate phone number). We use `DBMS_OUTPUT.PUT_LINE` or `RAISE_APPLICATION_ERROR` to show clear, user-friendly messages instead of raw Oracle errors.
5. **Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?**
   `COMMIT` should happen in the calling program (or at the end of a full transaction block) so that multiple procedures can run as a single atomic unit. If procedure 1 succeeds but procedure 2 fails, we can `ROLLBACK` everything.
6. **What does each window-function result tell you about your business, and what decision could someone make from it?**
   We use window functions to rank workers by completed orders, calculate running totals of material costs per month, and compare order costs to the average. This helps the boss decide which carpenters to reward or which materials are too expensive.
7. **How will you prove that every object you created compiled without errors?**
   By querying `USER_OBJECTS` where `STATUS = 'VALID'` and checking the `USER_ERRORS` view.
8. **What naming convention will you use?**
   Prefixes: `p_` for parameters, `v_` for local variables, `e_` for exceptions, `proc_` for procedures, `func_` for functions, `pkg_` for packages. This makes the code readable and maintainable.
