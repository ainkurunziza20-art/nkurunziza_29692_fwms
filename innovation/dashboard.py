import tkinter as tk
from tkinter import ttk
import oracledb

def fetch_data():
    try:
        # Connect to Oracle
        connection = oracledb.connect(
            user="nkurunziza_admin",
            password="nkurunziza",
            dsn="localhost:1521/grpi_29692_nkurunziza_fwms_db"
        )
        cursor = connection.cursor()
        
        # Fetch data from the view
        cursor.execute("SELECT worker_name, total_orders FROM vw_worker_performance")
        rows = cursor.fetchall()
        
        # Clear previous data
        for row in tree.get_children():
            tree.delete(row)
            
        # Insert new data
        for row in rows:
            tree.insert("", "end", values=row)
            
        connection.close()
        status_label.config(text="Live data loaded from Oracle PDB!", fg="green")
    except Exception as e:
        status_label.config(text=f"Error: {e}", fg="red")

# Create main window
root = tk.Tk()
root.title("Kwizera Decor - Live Innovation Dashboard")
root.geometry("500x400")

# Title Label
tk.Label(root, text="Worker Performance Dashboard", font=("Arial", 16, "bold")).pack(pady=10)

# Refresh Button
tk.Button(root, text="Load Live Data from Oracle", command=fetch_data, bg="blue", fg="white").pack(pady=5)

# Table (Treeview)
columns = ("Worker Name", "Total Orders")
tree = ttk.Treeview(root, columns=columns, show="headings")
tree.heading("Worker Name", text="Worker Name")
tree.heading("Total Orders", text="Total Orders")
tree.pack(pady=10, fill="x")

# Status Label
status_label = tk.Label(root, text="Waiting for data...", fg="black")
status_label.pack(pady=10)

root.mainloop()