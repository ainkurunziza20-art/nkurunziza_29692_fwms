-- Name: Nkurunziza Aimable
-- Student ID: 29692
-- Group: Group I
-- Project: FWMS

-- 1. Calculation Function
CREATE OR REPLACE FUNCTION func_calculate_material_cost (
    p_order_id IN NUMBER
) RETURN NUMBER AS
    v_total_cost NUMBER := 0;
BEGIN
    SELECT SUM(om.quantity_used * m.unit_price)
    INTO v_total_cost
    FROM order_materials om
    JOIN materials m ON om.material_id = m.material_id
    WHERE om.order_id = p_order_id;
    
    RETURN NVL(v_total_cost, 0);
EXCEPTION
    WHEN OTHERS THEN
        RETURN -1;
END;
/

-- 2. Lookup Function (How many pending orders does a worker have?)
CREATE OR REPLACE FUNCTION func_worker_pending_orders (
    p_worker_id IN NUMBER
) RETURN NUMBER AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM orders
    WHERE worker_id = p_worker_id AND delivery_status = 'Pending';
    RETURN v_count;
EXCEPTION
    WHEN OTHERS THEN
        RETURN -1;
END;
/

-- 3. Validation Function (Checks if a phone number starts with 078 or 079 and is 10 digits)
CREATE OR REPLACE FUNCTION func_validate_phone (
    p_phone IN VARCHAR2
) RETURN BOOLEAN AS
BEGIN
    IF REGEXP_LIKE(p_phone, '^(078|079)\d{7}$') THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
/
