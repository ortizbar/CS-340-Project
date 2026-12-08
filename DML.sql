-- read Customers

SELECT
    customer_id,
    first_name,
    last_name,
    email
FROM customers
ORDER BY customer_id;

-- read Employees

SELECT
    employee_id,
    first_name,
    last_name
FROM employees
ORDER BY employee_id;

-- read Genres

SELECT
    genre_id,
    genre_type
FROM genres
ORDER BY genre_id;

--read Books

SELECT
    book_id,
    title,
    author,
    price,
    genre_id
FROM books
ORDER BY book_id;

-- read Sales

SELECT
    sale_id,
    customer_id,
    employee_id,
    sale_date,
    total_price
FROM sales
ORDER BY sale_id;

-- read Sale_items

SELECT
    sale_item_id,
    sale_id,
    book_id,
    quantity,
    unit_price
FROM sale_items
ORDER BY sale_item_id;

-- join query to display titles instead of book_id

SELECT
    si.sale_item_id,
    si.sale_id,
    b.title,
    si.quantity,
    si.unit_price
FROM sale_items si
JOIN books b
    ON si.book_id = b.book_id
ORDER BY si.sale_item_id;

-- example call statements 

--reset database
--CALL sp_ResetBookstoreDB();

-- create Sale Item
--CALL create_sale_item(
    --1,
    --2,
    --2,
    --5.00
--);

-- update Sale Item
--CALL update_sale_item(
    --12,
    --1,
    --1,
    --3
    --20.00
--);

-- delete Sale Item
--CALL delete_sale_item(
    --12
--);
