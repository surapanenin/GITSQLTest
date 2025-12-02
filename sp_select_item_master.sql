-- Stored Procedure: sp_select_item_master
-- Description: Selects all lines/rows from the t_item_master table
--              Optional parameters allow filtering by item_id and/or item_code
-- Author: Generated
-- Date: Created

CREATE PROCEDURE sp_select_item_master
    @item_id INT = NULL,
    @item_code NVARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT *
    FROM t_item_master
    WHERE (@item_id IS NULL OR item_id = @item_id)
      AND (@item_code IS NULL OR item_code = @item_code)
    ORDER BY item_id; -- Adjust the ORDER BY column based on your table structure

    select *  from t_stored_item where actual_qty > 0;
    
    -- Loop through order lines
    DECLARE @order_line_id INT;
    DECLARE @order_id INT;
    DECLARE @line_item_id INT;
    DECLARE @line_quantity DECIMAL(18, 2);
    DECLARE @line_price DECIMAL(18, 2);
    
    -- Declare cursor for order lines
    DECLARE order_line_cursor CURSOR FOR
    SELECT 
        order_line_id,
        order_id,
        item_id,
        quantity,
        price
    FROM t_order_line  -- Adjust table name if different
    WHERE (@item_id IS NULL OR item_id = @item_id)
    ORDER BY order_id, order_line_id;
    
    -- Open cursor and start loop
    OPEN order_line_cursor;
    
    FETCH NEXT FROM order_line_cursor
    INTO @order_line_id, @order_id, @line_item_id, @line_quantity, @line_price;
    
    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Process each order line here
        -- Example: You can perform calculations, updates, or insert into temp tables
        
        -- Example: Select order line details with item master information
        SELECT 
            ol.order_line_id,
            ol.order_id,
            ol.item_id,
            im.item_code,
            im.item_name,
            ol.quantity,
            ol.price,
            (ol.quantity * ol.price) AS line_total
        FROM t_order_line ol
        INNER JOIN t_item_master im ON ol.item_id = im.item_id
        WHERE ol.order_line_id = @order_line_id;
        
        -- Fetch next order line
        FETCH NEXT FROM order_line_cursor
        INTO @order_line_id, @order_id, @line_item_id, @line_quantity, @line_price;
    END;
    
    -- Close and deallocate cursor
    CLOSE order_line_cursor;
    DEALLOCATE order_line_cursor;
END
GO

-- Example usage:
-- EXEC sp_select_item_master;                    -- Select all records
-- EXEC sp_select_item_master @item_id = 1;       -- Select by item_id
-- EXEC sp_select_item_master @item_code = 'ABC'; -- Select by item_code
-- EXEC sp_select_item_master @item_id = 1, @item_code = 'ABC'; -- Select with both filters
GO

