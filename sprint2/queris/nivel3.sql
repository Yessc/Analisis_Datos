USE empresa;

/*Crea una nova taula que reflecteixi l'estat de les targetes de crèdit basat en si les tres últimes transaccions han estat declinades aleshores és inactiu, 
si almenys una no és rebutjada aleshores és actiu. Partint d’aquesta taula respon:
👉 Quantes targetes estan actives?*/
    # hay un total de 126

CREATE TABLE estado_tarjetas AS
SELECT 
    card_id,
    SUM(declined = TRUE) AS aceptada,
    SUM(declined = FALSE) AS denegada,
    CASE
        WHEN SUM(declined = TRUE) >= 1 THEN 'activa'
        ELSE 'inactiva'
    END AS estado
FROM (
    SELECT
        card_id,
        timestamp,
        declined,
        ROW_NUMBER() OVER (
            PARTITION BY card_id
            ORDER BY timestamp DESC
        ) AS numero
    FROM transaction
) AS ultimas
WHERE numero <= 3
GROUP BY card_id;

SELECT COUNT(*) as total_activas
FROM estado_tarjetas
WHERE estado = 'activa';


/*Crea una taula amb la qual puguem unir les dades de l'arxiu de products.csv amb la base de dades creada 
(ja que fins ara no podíem fer-ho), tenint en compte que des de transaction tens product_ids. Genera la següent consulta:

👉 Necessitem conèixer el nombre de vegades que s'ha venut cada producte.*/


-- tabla products
CREATE TABLE IF NOT EXISTS products (
    id VARCHAR(100) PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10, 2),
    colour VARCHAR(50),
    weigth DECIMAL(10, 1),
    warehouse_id VARCHAR(100),
    category VARCHAR(200),
    brand VARCHAR(200),
    cost DECIMAL(10, 2),
    launch_date DATE
);
LOAD DATA LOCAL INFILE '/home/jdc/Escritorio/ITacademy/especializacion/basedatosempresa/N1-Ex.8__products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@id, @product_name, @price, @colour, @weight, @warehouse_id, @category, @brand, @cost, @launch_date)
SET
    id = @id,
    product_name = @product_name,
    price = REPLACE(@price, '$', ''),
    colour = @colour,
    weigth = @weight,
    warehouse_id = @warehouse_id,
    category = @category,
    brand = @brand,
    cost = REPLACE(@cost, '$', ''),
    launch_date = @launch_date;

-- creamos tabla intermedia 
CREATE TABLE IF NOT EXISTS transaction_products (
    transaction_id VARCHAR(255),
    product_id VARCHAR(100),
    PRIMARY KEY (transaction_id, product_id),
    FOREIGN KEY (transaction_id) REFERENCES transaction(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- insertamos datos
INSERT INTO transaction_products (transaction_id, product_id)
SELECT
    t.id,
    TRIM(j.product_id)
FROM transaction t
JOIN JSON_TABLE(
    CONCAT('["', REPLACE(t.products_ids, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        product_id VARCHAR(100) PATH '$'
    )
) AS j;

-- consulta que pide el ejercicio
SELECT product_id, COUNT(*) AS total_vendido 
FROM transaction_products
GROUP BY product_id
ORDER BY total_vendido DESC;

