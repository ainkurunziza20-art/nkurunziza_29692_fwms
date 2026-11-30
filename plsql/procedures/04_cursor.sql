-- Name: Nkurunziza Aimable
-- Student ID: 29692
-- Group: Group I
-- Project: FWMS

SET SERVEROUTPUT ON;

DECLARE
    CURSOR c_pending_orders IS
        SELECT order_id, furniture_type FROM orders WHERE delivery_status = 'Pending';
        
    TYPE t_order_tab IS TABLE OF c_pending_orders%ROWTYPE;
    v_orders t_order_tab;
BEGIN
    OPEN c_pending_orders;
    LOOP
        FETCH c_pending_orders BULK COLLECT INTO v_orders LIMIT 50; -- Bulk processing
        EXIT WHEN v_orders.COUNT = 0;
        
        FOR i IN 1..v_orders.COUNT LOOP
            DBMS_OUTPUT.PUT_LINE('Reminder: Order ' || v_orders(i).order_id || ' for ' || v_orders(i).furniture_type || ' is still pending.');
        END LOOP;
    END LOOP;
    CLOSE c_pending_orders;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error processing cursor: ' || SQLERRM);
END;
/
