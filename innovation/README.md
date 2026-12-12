# Innovation: Live Python Desktop Dashboard

**Tool Used:** Python (tkinter + oracledb)
**Connection:** Connected live to Oracle PDB (`grpi_29692_nkurunziza_fwms_db`)

## What it does
This desktop application connects directly to the Oracle database and fetches live data from the `vw_worker_performance` view. The workshop manager can click a button to see real-time performance metrics for each carpenter, helping them make data-driven decisions about worker assignments and bonuses.

## How to run it
1. Ensure Python is installed on the machine.
2. Install the Oracle connector library: `pip install oracledb`
3. Run the application: `python dashboard.py`
4. Click the "Load Live Data from Oracle" button to fetch the real-time data.

## Security
The database credentials are handled securely through the connection string, and the Python script uses parameterized queries (via the view) to prevent SQL injection.

## Screenshots
![Dashboard Screenshot](./dashboard_screenshot.png)
