-- 1. Rank Workers by Completed Orders
SELECT worker_id, COUNT(order_id) AS completed_orders,
       RANK() OVER (ORDER BY COUNT(order_id) DESC) as worker_rank
FROM orders
WHERE delivery_status = 'Delivered'
GROUP BY worker_id;

-- 2. Running Total of Material Costs per Order (Comparing rows)
SELECT order_id, material_id, quantity_used,
       SUM(quantity_used) OVER (PARTITION BY order_id ORDER BY material_id) as running_total_materials
FROM order_materials;

-- 3. Compare an Order's Material Cost to the Average Cost
SELECT order_id, 
       func_calculate_material_cost(order_id) AS order_cost,
       AVG(func_calculate_material_cost(order_id)) OVER () AS avg_order_cost
FROM orders
WHERE ROWNUM <= 10;
