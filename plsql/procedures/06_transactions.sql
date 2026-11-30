-- Test Transaction
BEGIN
    -- Start a transaction by inserting a new order
    INSERT INTO orders (customer_id, furniture_type, delivery_status) 
    VALUES (1, 'Test Table', 'Pending');
    
    SAVEPOINT before_update;
    
    -- Update the status
    UPDATE orders SET delivery_status = 'Delivered' WHERE furniture_type = 'Test Table';
    
    -- Something goes wrong, rollback to savepoint
    ROLLBACK TO before_update;
    
    -- Rollback everything
    ROLLBACK;
    
    DBMS_OUTPUT.PUT_LINE('Transaction rolled back successfully. No data was saved.');
END;
/
