class Gremio {
  const magos

  method initialize() { //Versión usando initialize
    if (magos.size() < 2)
      throw new DomainException(message = "Cantidad de miembros insuficiente para creación de gremio!")  
  }

  method desafiar(rival) {
    if (rival.esVencidoPor(self))
      self.robarPuntos(rival)
  }

  method esVencidoPor(rival) = rival.poderTotal() > self.resistenciaMagica()

  method resistenciaMagica() = magos.sum{ mago => mago.resistenciaMagica() } + self.lider().resistenciaMagica()

  method lider() = magos.max{ mago => mago.poderTotal() }.lider()

  method poderTotal() = magos.sum{ mago => mago.poderTotal() }

  method robarPuntos(rival) {
    self.lider().aumentarEnergia(rival.energiaPerdida())
    rival.perderEnergia()
  }

  method energiaPerdida() {
    return magos.sum{ mago => mago.energiaPerdida() }
    // No dice nada el enunciado
  }

}


object gremio {

  method crear(magos) {  //Versión usando un companion
    if (magos.size() < 2)
      throw new DomainException(message = "Cantidad de miembros insuficiente para creación de gremio!")
      
    return new Gremio(magos = magos)
  }
}