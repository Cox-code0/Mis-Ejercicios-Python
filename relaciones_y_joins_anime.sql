CREATE TABLE Personajes(
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(50),
    anime VARCHAR(50),
    nivel_pelea INT
);

INSERT INTO Personajes(nombre, anime, nivel_pelea) 
VALUES 
('Goku', 'Dragon Ball', 9000), 
('Naruto', 'Naruto Shipuden',5000), 
('Luffy', 'One Piece',4000);

CREATE TABLE Habilidades(
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    tecnica VARCHAR(50),
    elemento VARCHAR(50),
    ID_PERSONAJES INT,
    FOREIGN KEY (ID_PERSONAJES) REFERENCES Personajes(ID)
);

INSERT INTO Habilidades(tecnica, elemento, ID_PERSONAJES)
VALUES
('Kamehameha', 'Energia/Ki', 1),
('Rasengan', 'Viento', 2),
('Gomu Gomu no Mi', 'Goma/Fisico', 3);
SELECT 
    COUNT(nivel_pelea) AS nivel_pelea,
    SUM(nivel_pelea) AS suma ,
    AVG(nivel_pelea) AS promedio,
    MAX(nivel_pelea) AS Maxio_poder,
    MIN(nivel_pelea) AS Minimo_poder
FROM Personajes;
SELECT * FROM Personajes
ORDER BY nivel_pelea DESC;


SELECT * FROM Personajes JOIN Habilidades ON Personajes.ID = Habilidades.ID_PERSONAJES;

