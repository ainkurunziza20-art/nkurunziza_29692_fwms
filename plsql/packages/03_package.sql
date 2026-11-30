-- Name: Nkurunziza Aimable
-- Student ID: 29692
-- Group: Group I
-- Project: FWMS

-- Package Specification
CREATE OR REPLACE PACKAGE pkg_fwms_orders AS
    PROCEDURE add_new_order(p_cust_id NUMBER, p_furniture VARCHAR2);
    FUNCTION get_order_status(p_order_id NUMBER) RETURN VARCHAR2;
END pkg_fwms_orders;
/

-- Package Body
CREATE OR REPLACE PACKAGE BODY pkg_fwms_orders AS

    -- Private Function (Not declared in the spec, so users cannot call it directly)
    FUNCTION is_valid_customer(p_cust_id NUMBER) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM customers WHERE customer_id = p_cust_id;
        RETURN v_count > 0;
    END is_valid_customer;

    -- Public Procedure
    PROCEDURE add_new_order(p_cust_id NUMBER, p_furniture VARCHAR2) IS
    BEGIN
        IF NOT is_valid_customer(p_cust_id) THEN
            RAISE_APPLICATION_ERROR(-20002, 'Invalid Customer ID.');
        END IF;
        
        INSERT INTO orders (customer_id, furniture_type, delivery_status)
        VALUES (p_cust_id, p_furniture, 'Pending');
        
        DBMS_OUTPUT.PUT_LINE('Order added via Package.');
    END add_new_order;

    -- Public Function
    FUNCTION get_order_status(p_order_id NUMBER) RETURN VARCHAR2 IS
        v_status orders.delivery_status%TYPE;
    BEGIN
        SELECT delivery_status INTO v_status FROM orders WHERE order_id = p_order_id;
        RETURN v_status;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 'Order Not Found';
    END get_order_status;

END pkg_fwms_orders;
/
