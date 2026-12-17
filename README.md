# Furniture Workshop Management System (FWMS)

**Student:** Nkurunziza Aimable
**Student ID:** 29692
**Group:** Group I
**PDB Name:** grpi_29692_nkurunziza_fwms_db

## Problem and Objectives
Kwizera Decor manages custom furniture orders from memory, leading to duplicate material purchases, delays, and lost records. 
**Main Objective:** Design and implement an Oracle database with PL/SQL to manage operations.
**Specific Objectives:** Track orders, manage inventory, and replace memory-based tracking with data-driven records.

## Data Source
- **Source:** Primary data collected from real-world business records of Kwizera Decor (anonymized).
- **Size:** 500+ records.
- **Link:** [Dataset Card](./data/dataset_card.md)

## Business Process
- **Modeling Tool:** draw.io (diagrams.net)
- **Published Diagram:** [Click here to view the interactive BPMN Diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&highlight=0000ff&edit=_blank&layers=1&nav=1&title=FWMS_Phase1_Diagram.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D1NL4AE8yduhPjADR7pBrkKO7Vv9YzBC9U%26export%3Ddownload)

## Database Design
- **ERD:** [Click here to view the ERD](./docs/design/erd.png)
- **Data Dictionary:** [Click here to view the Data Dictionary](./docs/design/data_dictionary.md)

## How to Run
1. Connect to the PDB: `sqlplus nkurunziza_admin/nkurunziza@localhost:1521/grpi_29692_nkurunziza_fwms_db`
2. Run `database/setup/01_create_pdb.sql` to `05_verify.sql` to set up the PDB and tablespaces.
3. Run `database/ddl/01_create_tables.sql` to `04_views.sql` to build the schema.
4. Run `plsql/procedures/01_procedures.sql` to load the PL/SQL logic.
5. Run `plsql/triggers/08_triggers.sql` to enable the security triggers.
6. Use `tests/test_scripts.sql` to verify everything works.

## PL/SQL, Triggers and Security
- **PL/SQL:** Contains 3 procedures, 3 functions, 1 package, explicit cursors, and window functions.
- **Triggers:** A compound trigger (`trg_protect_orders`) enforces the rule that employees cannot modify data on weekdays or holidays. 
- **Auditing:** An `audit_log` table records every allowed and denied attempt using an autonomous transaction.
- **Security:** Access control is enforced via roles, and SQL injection is prevented using bind variables.

## Innovation
- **Tool:** Oracle APEX (Interactive User Interface)
- **Description:** A web-based dashboard connected directly to the PDB. It allows the showroom attendant to check stock and view live orders.
- **Link:** [Click here to view the Innovation Documentation](./innovation/README.md)
## Data Pipeline, Challenges, and Future Work

### Data Pipeline
[Click here to view the Data Pipeline Diagram](./docs/pipeline/data_pipeline.png)

### Challenges Faced
1. **Fixing the Oracle TNS Listener on Windows:** The listener would not start because it was trying to resolve the machine name instead of the localhost. I fixed it by editing `listener.ora` to use `127.0.0.1`.
2. **Auditing with Rollbacks:** When the trigger denied an insert, the entire transaction rolled back, including the audit log. I solved this using `PRAGMA AUTONOMOUS_TRANSACTION` so the log commit is independent.
3. **Data Realism:** Ensuring the 500+ rows looked like real business data (varied phone numbers, districts, and prices) required careful cleaning and generation in Excel.

### Future Work
1. **SMS Notifications:** Integrate an SMS gateway to automatically alert customers when their furniture is ready for delivery.
2. **Web Interface:** Migrate from the Python desktop dashboard to a full web app (APEX or Flask) accessible from any device.
3. **Inventory Forecasting:** Add analytics to predict when materials will run out based on order trends.

## References
1. Kwizera Decor. (2026). *Interior Design & Home Decoration in Rwanda*.
2. Oracle. (2024). *Oracle Database PL/SQL Language Reference*.
3. Laudon, K. C., & Laudon, J. P. (2020). *Management Information Systems*.
