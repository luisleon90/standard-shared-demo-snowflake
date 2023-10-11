-- Redundantly creating a duplicate table from orders_source
CREATE OR REPLACE TABLE orders_temp AS 
SELECT * FROM orders_source;

-- Unnecessary casting and transformation
CREATE OR REPLACE TABLE staging_orders AS 
SELECT 
    CAST(order_id AS STRING) AS order_id,
    TO_DATE(order_date) AS order_date,
    total_amount * 1 AS total_amount,
    'Order' AS type
FROM 
    orders_temp;

DROP TABLE orders_temp;

-- Randomly splitting line_items into two temp tables and then joining them
CREATE OR REPLACE TABLE temp_line_items_1 AS 
SELECT 
    order_id,
    product_id
FROM 
    line_items_source
WHERE 
    order_id % 2 = 0;

CREATE OR REPLACE TABLE temp_line_items_2 AS 
SELECT 
    order_id,
    quantity,
    price
FROM 
    line_items_source
WHERE 
    order_id % 2 <> 0;

CREATE OR REPLACE TABLE staging_line_items AS 
SELECT 
    t1.order_id,
    t1.product_id,
    t2.quantity,
    t2.price
FROM 
    temp_line_items_1 t1
JOIN
    temp_line_items_2 t2 ON t1.order_id = t2.order_id;

DROP TABLE temp_line_items_1;
DROP TABLE temp_line_items_2;

CREATE OR REPLACE TABLE staging_parts AS 
SELECT 
    part_id,
    part_name || '' AS part_name,
    cost * (100/100) AS cost
FROM 
    parts_source;

-- Overly verbose table creation
CREATE OR REPLACE TABLE staging_suppliers AS 
SELECT 
    supplier_id AS supplier_id,
    supplier_name AS supplier_name
FROM 
    suppliers_source WHERE supplier_id IS NOT NULL;

-- Messy join with parts to get supplier_cost, which is already in source
CREATE OR REPLACE TABLE staging_part_suppliers AS 
SELECT 
    ps.part_id,
    ps.supplier_id,
    p.cost + COALESCE(ps.supplier_cost, 0) AS supplier_cost
FROM 
    part_suppliers_source ps
JOIN
    parts_source p ON ps.part_id = p.part_id;


-- Procedure with convoluted logic

CREATE OR REPLACE PROCEDURE ecommerce_gross_margin()
    RETURNS STRING
    LANGUAGE JAVASCRIPT
    EXECUTE AS CALLER
AS $$

try {
    var sql_command;

    sql_command = `
    CREATE OR REPLACE TEMP TABLE tmp_combined AS 
    SELECT 
        o.order_id,
        o.order_date,
        li.product_id,
        li.quantity,
        p.cost AS part_cost,
        CASE 
            WHEN p.cost <> ps.supplier_cost THEN ps.supplier_cost
            ELSE p.cost
        END AS adjusted_cost,
        li.quantity * li.price AS sale_amount
    FROM 
        staging_orders o, staging_line_items li, staging_parts p, staging_part_suppliers ps
    WHERE 
        o.order_id = li.order_id AND li.product_id = p.part_id AND p.part_id = ps.part_id;
    `;
    $snowflake.execute({sqlText: sql_command});

    // Creating a temporary gross margin calculation table
    sql_command = `
    CREATE OR REPLACE TEMP TABLE tmp_gross_margin AS 
    SELECT 
        order_id, 
        order_date,
        SUM(sale_amount) AS total_sales, 
        SUM(quantity * adjusted_cost) AS total_cost, 
        SUM(sale_amount) - SUM(quantity * adjusted_cost) AS gross_margin 
    FROM tmp_combined
    WHERE 
        total_sales > 0 AND total_cost > 0
    GROUP BY order_id, order_date 
    HAVING SUM(sale_amount) > SUM(quantity * adjusted_cost);
    `;
    $snowflake.execute({sqlText: sql_command});

    // MERGE statement to update or insert into the order_gross_margin table
    sql_command = `
    MERGE INTO order_gross_margin ogm
    USING tmp_gross_margin tgm
    ON ogm.order_id = tgm.order_id
    WHEN MATCHED THEN 
        UPDATE SET 
            ogm.total_sales = tgm.total_sales,
            ogm.total_cost = tgm.total_cost,
            ogm.gross_margin = tgm.gross_margin
    WHEN NOT MATCHED THEN 
        INSERT (order_id, order_date, total_sales, total_cost, gross_margin)
        VALUES (tgm.order_id, tgm.order_date, tgm.total_sales, tgm.total_cost, tgm.gross_margin);
    `;
    $snowflake.execute({sqlText: sql_command});

    sql_command = "GRANT SELECT ON TABLE order_gross_margin TO ROLE full_access;";
    $snowflake.execute({sqlText: sql_command});
    sql_command = "GRANT INSERT, SELECT ON TABLE order_gross_margin TO ROLE limited_access;";
    $snowflake.execute({sqlText: sql_command});

    return "Done!";
} catch(err) {
    return "Failed because: " + err;  
}

$$;

-- Call procedure:
-- CALL ecommerce_gross_margin();
