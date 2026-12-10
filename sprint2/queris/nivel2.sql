USE empresa;
/*Identifica els cinc dies que es va generar 
la quantitat més gran d'ingressos a l'empresa per vendes.
 Mostra la data de cada transacció juntament amb el total de les vendes.*/

SELECT DATE(timestamp) AS dia, SUM(amount) AS ventas_x_dia
FROM transaction
GROUP BY DATE(timestamp)
ORDER BY ventas_x_dia DESC
LIMIT 5;


/*Presenta el nom, telèfon, país, data i amount, d'aquelles empreses que van 
realitzar transaccions amb un valor comprès entre 350 i 400 euros i en alguna
 d'aquestes dates: 29 d'abril del 2015, 20 de juliol del 2018 i 13 de març 
 del 2024. Ordena els resultats de major a menor quantitat.*/

SELECT cp.company_name, cp.phone, cp.country, t.timestamp, t.amount
FROM company cp
JOIN transaction t ON t.business_id = cp.company_id
WHERE t.amount BETWEEN 350 AND 400
AND DATE(t.timestamp) IN ('2015-04-29', '2018-07-20', '2024-03-13')
ORDER BY t.amount DESC;


/*Necessitem optimitzar l'assignació dels recursos i dependrà de la 
capacitat operativa que es requereixi, per la qual cosa et demanen la 
informació sobre la quantitat de transaccions que realitzen les 
empreses, però el departament de recursos humans és exigent i vol un 
llistat de les empreses on especifiquis si tenen igual o més de 400 transaccions o menys.*/

SELECT t.business_id, cp.company_name,
    CASE
        WHEN COUNT(t.amount) >= 400 THEN 'Transacion >= 400'
        ELSE 'Transaccion < 400'
    END AS Clasificacion_transaccion

FROM transaction t
JOIN company cp ON cp.company_id = t.business_id
GROUP BY t.business_id;


/*Elimina de la taula transaction el registre 
amb ID 000447FE-B650-4DCF-85DE-C7ED0EE1CAAD de la base de dades.*/

DELETE FROM transaction
WHERE id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';

SELECT * FROM transaction
WHERE id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';

SELECT * FROM company;

DROP VIEW VistaMarketing;


/*La secció de màrqueting desitja tenir accés a informació 
específica per a realitzar anàlisi i estratègies efectives. 
S'ha sol·licitat crear una vista que proporcioni detalls clau 
sobre les companyies i les seves transaccions. Serà necessària 
que creïs una vista anomenada VistaMarketing que contingui la 
següent informació: Nom de la companyia. Telèfon de contacte. 
País de residència. Mitjana de compra realitzat per cada companyia. 
Presenta la vista creada, ordenant les dades de major a menor mitjana de compra.*/

CREATE VIEW VistaMarketing AS
SELECT cp.company_name, cp.phone, cp.country, ROUND(AVG(t.amount), 2) AS venta_media
FROM transaction t, company cp
WHERE t.business_id = cp.company_id
GROUP BY t.business_id
ORDER BY cp.company_name DESC;

SELECT *
FROM VistaMarketing
ORDER BY venta_media DESC;
