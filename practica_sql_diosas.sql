CREATE TABLE Diosas(
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Diosas VARCHAR(100),
    edad INT,
    nacimiento TEXT
);

INSERT INTO Diosas(Diosas, edad, nacimiento)
VALUES
('Freya', 30, '20-8-1999'),
('Persefone', 29, '21-1-1989'),
('Afrodita', 26, '10-9-2001'),
('Tomayo', 23, '4-6-2000'),
('Athena', 26, '2000-05-15');

SELECT Diosas, edad FROM Diosas WHERE edad > 25;

UPDATE Diosas SET edad = 24 WHERE ID = 4;
UPDATE Diosas SET Diosas = 'Tamayo' WHERE ID = 4;

SELECT 
  SUM(edad) AS Suma_Diosas,
  COUNT(*) AS Diosas_totales
FROM Diosas;

DELETE FROM Diosas WHERE ID = 5;

SELECT edad, COUNT(*) AS TOTAL FROM Diosas
GROUP BY edad;

SELECT * FROM Diosas;
