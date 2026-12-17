import tkinter as tk
from tkinter import ttk
import oracledb

def fetch_data():
    try:
        connection = oracledb.connect(
            user="nkurunziza_admin",
            password="nkurunziza",
            dsn="localhost:1521/grpi_29692_nkurunziza_fwms_db"
        )
        cursor = connection.cursor()
        
        # 1. Worker Performance
        cursor.execute("SELECT worker_name, total_orders FROM vw_worker_performance")
        worker_rows = cursor.fetchall()
        
        for row in worker_tree.get_children():
            worker_tree.delete(row)
        for row in worker_rows:
            worker_tree.insert("", "end", values=row)
            
        # 2. Recent Orders (JOIN with Customers)
        cursor.execute("""
            SELECT o.order_id, c.name, o.furniture_type, o.delivery_status
            FROM orders o
            JOIN customers c ON o.customer_id = c.customer_id
            WHERE ROWNUM <= 6
        """)
        order_rows = cursor.fetchall()
        
        for row in order_tree.get_children():
            order_tree.delete(row)
        for row in order_rows:
            order_tree.insert("", "end", values=row)
            
        # 3. Totals
        cursor.execute("SELECT COUNT(*) FROM customers")
        total_customers = cursor.fetchone()[0]
        
        cursor.execute("SELECT COUNT(*) FROM orders")
        total_orders = cursor.fetchone()[0]
        
        cursor.execute("SELECT COUNT(*) FROM materials")
        total_materials = cursor.fetchone()[0]
        
        connection.close()
        
        summary_label.config(
            text=f"LIVE SUMMARY  |  Customers: {total_customers}  |  Orders: {total_orders}  |  Materials: {total_materials}",
            fg="green",
            font=("Arial", 11, "bold")
        )
        
        draw_chart(worker_rows)
        
    except Exception as e:
        summary_label.config(text=f"Error: {e}", fg="red")

def draw_chart(rows):
    canvas.delete("all")
    if not rows:
        return
    
    max_val = max(r[1] for r in rows)
    width = 550
    height = 150
    bar_width = width / (len(rows) * 2)
    
    for i, (name, val) in enumerate(rows):
        x0 = i * (bar_width * 2) + 40
        y0 = height - (val / max_val) * 110
        x1 = x0 + bar_width
        y1 = height
        
        canvas.create_rectangle(x0, y0, x1, y1, fill="blue")
        canvas.create_text(x0 + bar_width / 2, y1 + 8, text=name, fill="white", font=("Arial", 8))
        canvas.create_text(x0 + bar_width / 2, y0 - 8, text=str(val), fill="white", font=("Arial", 8))

root = tk.Tk()
root.title("Kwizera Decor - Live Innovation Dashboard")
root.geometry("850x680")
root.configure(bg="#f0f0f0")

tk.Label(root, text="Kwizera Decor Live Dashboard", font=("Arial", 15, "bold"), bg="#f0f0f0").pack(pady=5)

tk.Button(root, text="Load Live Data from Oracle", command=fetch_data, bg="blue", fg="white", font=("Arial", 10, "bold"), padx=8, pady=3).pack(pady=3)

summary_label = tk.Label(root, text="Click the button to load live data...", fg="black", bg="#f0f0f0")
summary_label.pack(pady=3)

# Worker Performance Section
tk.Label(root, text="Worker Performance (Summary View):", font=("Arial", 10, "bold"), bg="#f0f0f0").pack()
worker_tree = ttk.Treeview(root, columns=("Worker", "Orders"), show="headings", height=5)
worker_tree.heading("Worker", text="Worker Name")
worker_tree.heading("Orders", text="Total Orders")
worker_tree.pack(fill="x", padx=20, pady=3)

# Bar Chart
canvas = tk.Canvas(root, width=550, height=160, bg="black")
canvas.pack(pady=5)

# Customer Orders Section
tk.Label(root, text="Recent Customer Orders (JOIN):", font=("Arial", 10, "bold"), bg="#f0f0f0").pack()
order_tree = ttk.Treeview(root, columns=("OrderID", "Customer", "Furniture", "Status"), show="headings", height=5)
order_tree.heading("OrderID", text="Order ID")
order_tree.heading("Customer", text="Customer Name")
order_tree.heading("Furniture", text="Furniture Type")
order_tree.heading("Status", text="Status")
order_tree.pack(fill="x", padx=20, pady=3)

root.mainloop()
