class Personaje:
    def __init__(self,nombre, vida):
        self.nombre = nombre
        self.vida = vida
        self.monedas = 50
    def __str__(self):
      return(f"Hola Aventurero soy {self.nombre} y mi edad en este mundo es de {self.vida} y tengo estas cantidad de de monedas para negociar {self.monedas}")

class Arquero(Personaje):
   def __init__(self,nombre,vida,arco):
      super().__init__(nombre,vida)
      self.flechas = 100
      self.arco = arco
   def __str__(self):
      presnetacion_Base = super().__str__()
      return(f"{presnetacion_Base} y mi arco encantando tiene vida y se llama {self.arco} y la cantidad de flechas que tengo para pelear son de {self.flechas}")
   def cargar_flechas(self,cantidad):
      self.flechas += cantidad










player = Personaje('ashe' , '100')
print(player)

print("-" * 30)

Player2 = Arquero('Afrodita', 150, 'Bella')
print(Player2)
Player2.cargar_flechas(100)

print(f"Muchas gracias por estas flechas Aventurero ahora mis flechas son de total de {Player2.flechas}")
