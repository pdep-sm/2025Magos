import objetosMagicos.*
class Mago  {
  const nombre
  const objetosMagicos = []
  const poderInnato
  const property resistenciaMagica
  var energiaMagica
  var categoria

  method poderTotal() = poderInnato * self.poderObjetosMagicos()

  method poderObjetosMagicos() = objetosMagicos.sum{ objeto => objeto.poder(self)}

  method cantidadLetrasNombre() = nombre.length()

  method desafiar(rival) {
    if (rival.esVencidoPor(self))
      self.robarPuntos(rival)
  }

  method robarPuntos(rival) {
    self.aumentarEnergia(rival.energiaPerdida())
    rival.perderEnergia()
  }

  method aumentarEnergia(puntosEnergia) {
    energiaMagica += puntosEnergia
  }

  method esVencidoPor(rival) = categoria.esVencidoPor(self, rival)

  method energiaPerdida() = categoria.energiaPerdida(self)

  method perderEnergia() {
    energiaMagica -= self.energiaPerdida()
  }

  method lider() = self

}


object aprendiz {

  method esVencidoPor(mago, rival) = mago.resistenciaMagica() < rival.poderTotal()

  method energiaPerdida(mago) = mago.energiaMagica() / 2

}


object veterano {

  method esVencidoPor(mago, rival) = mago.resistenciaMagica() * 1.5 < rival.poderTotal()

  method energiaPerdida(mago) = mago.energiaMagica() / 4

}

object inmortal {

  method esVencidoPor(mago, rival) = false

  method energiaPerdida(mago) {
    throw new DomainException(message = "Mago inmortal nunca debe perder energía!")
  }

}