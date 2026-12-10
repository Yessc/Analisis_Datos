SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SELECT VERSION();
#exercici 8
#para poder poner los datos csv tuve que ejecutar en terminal mysql --local-infile=1 -u root -p empresa
TRUNCATE TABLE transaction; -- para eliminar la info de dentro de la tabla



USE empresa;


LOAD DATA LOCAL INFILE '/home/jdc/Escritorio/ITacademy/especializacion/basedatosempresa/N1-Ex.8__companies.csv'
INTO TABLE company
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE '/home/jdc/Escritorio/ITacademy/especializacion/basedatosempresa/N1-Ex.8__european_users.csv'
INTO TABLE users
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE '/home/jdc/Escritorio/ITacademy/especializacion/basedatosempresa/N1-Ex.8__american_users.csv'
INTO TABLE users
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE '/home/jdc/Escritorio/ITacademy/especializacion/basedatosempresa/N1-Ex.8__credit_cards.csv'
INTO TABLE credit_card
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE '/home/jdc/Escritorio/ITacademy/especializacion/basedatosempresa/N1-Ex.8__transactions.csv'
INTO TABLE transaction
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
