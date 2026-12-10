/*Estudia'ls i dissenya una base de dades amb un esquema d'estrella
 que contingui, almenys 4 taules de les quals puguis realitzar les següents consultes:
La taula de products.csv l'utilitzarem més endavant.*/

 -- Creamos la base de datos
    CREATE DATABASE IF NOT EXISTS empresa;
    USE empresa;

    -- Creamos la tabla company
    CREATE TABLE IF NOT EXISTS company (
        company_id VARCHAR(15) PRIMARY KEY,
        company_name VARCHAR(255),
        phone VARCHAR(15),
        email VARCHAR(100),
        country VARCHAR(100),
        website VARCHAR(255),
        merchant_category VARCHAR(255),
        merchant_price_position VARCHAR(255)
    );
    	   -- Tabla clientes
   CREATE TABLE IF NOT EXISTS users (
        id VARCHAR(100) PRIMARY KEY,
        name VARCHAR(100),
        surname VARCHAR(100),
        phone VARCHAR(15),
        email VARCHAR(100),
        birth_date DATETIME,
        country VARCHAR(100),
        city VARCHAR(100),
        postal_code VARCHAR(100),
        addres VARCHAR(200),
        signun_date VARCHAR(10),
        user_segment VARCHAR(100),
        income_band VARCHAR(100)
        );

   
   
-- tabla credit card
      CREATE TABLE IF NOT EXISTS credit_card (
        id VARCHAR(100) PRIMARY KEY,
        user_id VARCHAR(100),
        iban VARCHAR(100),
        pan VARCHAR(50),
        pin VARCHAR(4),
        cvv VARCHAR(3),
        track1 VARCHAR(200),
        track2 VARCHAR(200),
        expering_date VARCHAR(8),
        card_type VARCHAR(50),
        card_renewal_flag BOOLEAN,
        
        FOREIGN KEY (user_id) REFERENCES users(id)
        );
        
    -- Creamos la tabla transaction
    CREATE TABLE IF NOT EXISTS transaction (
        id VARCHAR(255) PRIMARY KEY,
        card_id VARCHAR(100),
        business_id VARCHAR(15), 
        timestamp TIMESTAMP,
        amount DECIMAL(10, 2),
        declined BOOLEAN,
        products_ids VARCHAR(300),
        user_id VARCHAR(100),
        lat FLOAT,
        longitude FLOAT,
        discount_amount DECIMAL(10, 2),
        tax_amount DECIMAL(10, 2),
        shipping_amount DECIMAL(10, 2),
        channel VARCHAR(20),
        campaing_id VARCHAR(100),
        device_type VARCHAR(20),
        is_international BOOLEAN,
        decline_reason VARCHAR(100),
        distance_km VARCHAR(20),
		FOREIGN KEY (card_id) REFERENCES credit_card(id),
		FOREIGN KEY (business_id) REFERENCES company(company_id),
		FOREIGN KEY (user_id) REFERENCES users(id)
    );


