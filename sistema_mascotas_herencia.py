class Mascota:
    def __init__(self,nombre, especie,edad):
        self.nombre = nombre
        self.especie = especie
        self.edad = edad
        self.felicidad = 50
    def __str__(self):
        return (f"Bienvenido! nombre de la mascota = {self.nombre} | especie = {self.especie} | edad = {self.edad} | felicidad = {self.felicidad}")
    def recibir_Caricia(self,):
        self.felicidad += 10
        print(f"Acariciaste a {self.nombre} aumento su felicidad a {self.felicidad}")

class Perro1(Mascota):
    def __init__(self,nombre,especie,edad, energia):
        super().__init__(nombre,especie,edad)
        self.energia = energia
    def __str__(self):
        Presentacion_base = super().__str__()
        return (f"{Presentacion_base} y su energia actual es de = {self.energia}")
    def correr(self,cantidad):
        self.cantidad = cantidad
        self.energia -= cantidad


Perro = Mascota('Relampago', 'Dogo Argentino', 20)
print(Perro)

Perro.recibir_Caricia()



Amigo = Perro1('Jose', 'Doberman' , 29, 100)
print(Amigo)
Amigo.correr(50)
print(f"su energia actual es de {Amigo.energia}")


