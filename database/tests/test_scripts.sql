-- Name: Nkurunziza Aimable
-- Student ID: 29692
-- Group: Group I
-- Project: FWMS

-- Test 1: Test the Procedure (Create an order)
DECLARE
    v_id NUMBER;
BEGIN
    proc_add_order(1, 'Dining Table', v_id);
    DBMS_OUTPUT.PUT_LINE('Test 1 Passed: Order created with ID ' || v_id);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 1 Failed: ' || SQLERRM);
END;
/

-- Test 2: Test the Function (Calculate Material Cost for Order 8)
SELECT func_calculate_material_cost(8) AS material_cost_for_order_8 FROM dual;

-- Test 3: Test the Package (Get Order Status)
SELECT pkg_fwms_orders.get_order_status(8) AS status_of_order_8 FROM dual;

-- Test 4: Test the Package Procedure (Invalid Customer ID)
BEGIN
    pkg_fwms_orders.add_new_order(99999, 'Test Chair'); -- 99999 doesn't exist
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 4 Passed: ' || SQLERRM);
END;
/
