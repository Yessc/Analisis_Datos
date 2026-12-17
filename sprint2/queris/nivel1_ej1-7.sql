USE transactions;

SELECT * FROM company;

SELECT * FROM transaction;


/*Llistat dels països que estan generant vendes.*/
SELECT c.country, COUNT(t.id) AS ventas
FROM company c 
JOIN transaction t ON c.id = t.company_id
WHERE t.declined = 0
GROUP BY c.country;



#Des de quants països es generen les vendes.

SELECT COUNT(DISTINCT c.country) AS numero_paises
FROM company c 
JOIN transaction t ON c.id = t.company_id
WHERE t.declined = 0;


#Identifica la companyia amb la mitjana més gran de vendes.

SELECT c.company_name, ROUND(AVG(amount),2) AS Media_ventas
FROM transaction t
JOIN company c ON t.company_id = c.id
GROUP BY c.company_name, c.id
ORDER BY Media_ventas DESC 
LIMIT 1;  


#Mostra totes les transaccions realitzades per empreses d'Alemanya.
SELECT * 
FROM transaction
WHERE company_id IN (
    SELECT id
    FROM company
    WHERE country = 'Germany'
);
                    
/*Llista les empreses que han realitzat transaccions 
per un amount superior a la mitjana de totes les transaccions. */       

SELECT id, company_name
FROM company
WHERE id IN (
    SELECT company_id
    FROM transaction
    WHERE amount> ( SELECT AVG(amount)
					FROM transaction
    )
);        

/*Eliminaran del sistema les empreses que no tenen transaccions 
registrades, entrega el llistat d'aquestes empreses.*/

SELECT id, company_name
FROM company c
WHERE NOT EXISTS (
    SELECT 1
    FROM transaction t
    WHERE t.company_id = c.id
);



/*El departament de Recursos Humans ha identificat un error en el 
número de compte associat a la targeta de crèdit amb ID CcU-2938. 
La informació que ha de mostrar-se per a aquest 
registre és: TR323456312213576817699999. 
Recorda mostrar que el canvi es va realitzar.*/


UPDATE credit_card
SET iban = 'TR323456312213576817699999'
WHERE id = 'Ccu-2938';

SELECT * 
FROM credit_card
WHERE id = 'Ccu-2938';



/*En la taula "transaction" ingressa una nova transacció amb la següent informació:*/


INSERT INTO company (id)
VALUES ('b-9999');

INSERT INTO credit_card (id)
VALUES ('CcU-9999');
 
INSERT INTO transaction (
    id,
    credit_card_id,
    company_id,
    user_id,
    lat,
    longitude,
    timestamp,
    amount,
    declined
)
VALUES (
    '108B1D1D-5B23-A76C-55EF-C568E49A99DD',
    'CcU-9999',
    'b-9999',
    '9999',
    '829.999',
    '-117.999',
    NOW(),
    '111.11',
    '0'
);

SELECT * 
FROM transaction 
WHERE id = '108B1D1D-5B23-A76C-55EF-C568E49A99DD';

#Des de recursos humans et sol·liciten eliminar la columna "pan" de la taula credit_card. 
#Recorda mostrar el canvi realitzat.
ALTER TABLE credit_card
ADD COLUMN pan VARCHAR(4);


ALTER TABLE credit_card
DROP COLUMN pan;

DESCRIBE credit_card;


ALTER TABLE credit_card
ADD COLUMN pan VARCHAR(4);



Select * from transaction;
SELECT *
FROM company
WHERE id = 'b-9999';


SELECT *
FROM crºedit_card;

