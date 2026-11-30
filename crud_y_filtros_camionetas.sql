

CREATE TABLE camionetas(
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    identificacion INT,
    marca TEXT,
    precio INT
);

INSERT INTO camionetas( marca, precio)
VALUES
( 'Toyota', 30000),
('Ford', 25000),
( 'Fiat', 15000),
( 'zapatilla', 100);

UPDATE camionetas SET identificacion = ID;


UPDATE camionetas SET precio = 32000 WHERE identificacion =  1;
UPDATE camionetas SET precio = 12000 WHERE identificacion =  2;
DELETE FROM camionetas WHERE identificacion = 4;


SELECT * FROM camionetas WHERE precio > 20000;
SELECT * FROM camionetas WHERE marca == 'Ford';

SELECT marca, COUNT(*) AS cantidad
FROM camionetas
GROUP BY marca;




SELECT COUNT(*) AS identificacion FROM camionetas;
SELECT * FROM camionetas;
