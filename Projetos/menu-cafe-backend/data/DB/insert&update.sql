INSERT INTO table_categories (
    id, 
    designation, 
    enabled, 
    created_at, 
    updated_at
) 
VALUES (
    null,
    "Beveradges",
    true,
    NOW(),
    NOW()
);

INSERT INTO table_categories
VALUES (
    null,
    "Food",
    true,
    NOW(),
    NOW()
);

INSERT INTO table_categories
VALUES (
    null,
    "Patries",
    true,
    NOW(),
    NOW()
);

INSERT INTO table_products
VALUES (
    null,
    2,
    "Pizza",
    "Pizza de Atum",
    350,
    true,
    true,
    NOW(),
    NOW()
);

INSERT INTO table_products
VALUES (
    null,
    2,
    "Cha",
    "Cha Verde",
    30,
    true,
    true,
    NOW(),
    NOW()
);

INSERT INTO table_products
VALUES (
    null,
    2,
    "Pao",
    "Pao de queijo",
    90,
    true,
    true,
    NOW(),
    NOW()
);

INSERT INTO table_products
VALUES (
    null,
    1,
    "PNEU",
    "Pneu 215R17",
    12000,
    true,
    true,
    NOW(),
    NOW()
);
    

-- atualizar o preco do produto com id 3

UPDATE table_products
SET price = 60
WHERE id = 3;

UPDATE table_products
SET name = "PIZZA ITALIANO", price = 400
WHERE id = 1;

UPDATE table_products
SET id_category = 1
WHERE id IN (2, 3);

-- Delete de produtos

DELETE FROM table_products
WHERE id = 5;

-- Ler Info

SELECT name, price FROM table_products;

SELECT * FROM table_products;

SELECT * FROM table_products WHERE price > 70;

SELECT * FROM table_products ORDER BY price DESC;

SELECT p.name, p.price, p.id_category, c.designation AS category
FROM table_products p
INNER JOIN table_categories c
ON p.id_category = c.id;








    
    

