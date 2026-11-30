CREATE TABLE Polleria(
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Fecha DATE,
    Nombre VARCHAR(50),
    Camion VARCHAR(50)
);

INSERT INTO Polleria(Fecha, Nombre, Camion)
VALUES
('2026-10-1', 'Shane', 'Ford500'),
('2026-10-14', 'Jennifer', 'Fiat340'),
('2026-10-17', 'Dixon', 'Toyota100');


CREATE TABLE Cantidad(
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Kilos VARCHAR (10),
    pollos INT,
    pata_muslo INT,
    alitas INT,
    pechuga INT,
    ID_kilos INT,
    FOREIGN KEY(ID_kilos) REFERENCES Polleria(ID)

);


INSERT INTO Cantidad(Kilos, pollos, pata_muslo, alitas, pechuga, ID_kilos)
VALUES 
('kilos', 10, 5, 8, 4, 1),
('kilos', 30, 15, 20, 12, 2),
('kilos', 12, 6, 10, 5, 3);

SELECT 
    COUNT(*) AS Total_Viajes,
    SUM(pollos) AS Total_Pollos,
    AVG(pechuga) AS Promedio_Pechugas,
    MAX(alitas) AS Maximo_Alitas,
    MIN(pollos) AS Minimo_Pollos
FROM Cantidad;
SELECT * FROM Cantidad ORDER BY pollos DESC;



UPDATE Polleria SET Nombre = 'Saint', Camion = 'Ford5000' WHERE ID = 1;
SELECT * FROM Polleria JOIN Cantidad ON Polleria.ID = Cantidad.ID_kilos;
