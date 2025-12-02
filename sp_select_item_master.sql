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
      -- Filter only items where description starts with 'Desc'
      AND description LIKE 'Desc%'
    ORDER BY item_number; -- Adjust the ORDER BY column based on your table structure

    select *  from t_stored_item where actual_qty > 0 
END
GO

-- Example usage:
-- EXEC sp_select_item_master;                    -- Select all records
-- EXEC sp_select_item_master @item_id = 1;       -- Select by item_id
-- EXEC sp_select_item_master @item_code = 'ABC'; -- Select by item_code
-- EXEC sp_select_item_master @item_id = 1, @item_code = 'ABC'; -- Select with both filters
GO

