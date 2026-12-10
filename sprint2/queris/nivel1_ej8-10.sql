use empresa;

select * from company;

select *  from users;

SELECT * from credit_card;

SELECT * from transaction;


#Realitza una subconsulta que mostri tots els usuaris amb més 
#de 80 transaccions utilitzant almenys 2 taules.
SELECT
    u.id, concat( u.name, '  ' ,u.surname) as user,
    (
        SELECT COUNT(*)
        FROM transaction t
        WHERE t.user_id = u.id
    ) AS total_transaction
FROM users u
WHERE id IN (
    SELECT user_id
    FROM transaction
    GROUP BY user_id
    HAVING COUNT(id) > 80
);


#Mostra la mitjana d'amount per IBAN de les targetes de crèdit a la 
#companyia Donec Ltd, utilitza almenys 2 taules.

SELECT cc.iban, ROUND(AVG(t.amount), 2) AS media, cp.company_name
FROM credit_card cc
JOIN transaction t ON t.card_id = cc.id
JOIN company cp ON t.business_id = cp.company_id
WHERE cp.company_name LIKE '%Donec Ltd%'
GROUP BY cc.iban, cp.company_name;
