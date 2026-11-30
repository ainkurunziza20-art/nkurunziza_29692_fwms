-- Name: Nkurunziza Aimable
-- Student ID: 29692
-- Group: Group I
-- Project: FWMS

CREATE OR REPLACE PROCEDURE proc_add_order (
    p_customer_id IN NUMBER,
    p_furniture_type IN VARCHAR2,
    p_order_id OUT NUMBER
) AS
BEGIN
    INSERT INTO orders (customer_id, furniture_type, delivery_status)
    VALUES (p_customer_id, p_furniture_type, 'Pending')
    RETURNING order_id INTO p_order_id;
    
    DBMS_OUTPUT.PUT_LINE('Order created successfully with ID: ' || p_order_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error creating order: ' || SQLERRM);
        RAISE;
END;
/

CREATE OR REPLACE PROCEDURE proc_assign_worker (
    p_order_id IN NUMBER,
    p_worker_id IN NUMBER,
    p_status IN OUT VARCHAR2
) AS
BEGIN
    UPDATE orders 
    SET worker_id = p_worker_id, delivery_status = 'In Production'
    WHERE order_id = p_order_id;
    
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Order ID not found.');
    END IF;
    
    p_status := 'In Production';
    DBMS_OUTPUT.PUT_LINE('Worker assigned. Status changed to: ' || p_status);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error assigning worker: ' || SQLERRM);
        RAISE;
END;
/

CREATE OR REPLACE PROCEDURE proc_update_status (
    p_order_id IN NUMBER,
    p_new_status IN VARCHAR2
) AS
BEGIN
    UPDATE orders SET delivery_status = p_new_status WHERE order_id = p_order_id;
    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Status updated successfully.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Order not found.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error updating status: ' || SQLERRM);
END;
/
