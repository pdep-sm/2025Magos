import objetosMagicos.*
class Mago  {
  const nombre
  const objetosMagicos = []
  const poderInnato
  const property resistenciaMagica
  var energiaMagica

  method poderTotal() = poderInnato * self.poderObjetosMagicos()

  method poderObjetosMagicos() = objetosMagicos.sum{ objeto => objeto.poder(self)}

  method cantidadLetrasNombre() = nombre.length()

  method desafiarMago(rival) {
    if (rival.esVencidoPor(self))
      self.robarPuntos(rival)
  }

  method robarPuntos(rival) {
    energiaMagica += rival.energiaPerdida()
    rival.perderEnergia()
  }

  method esVencidoPor(mago)

  method energiaPerdida()

  method perderEnergia() {
    energiaMagica -= self.energiaPerdida()
  }

}


class MagoAprendiz inherits Mago {

  override method esVencidoPor(mago) = resistenciaMagica < mago.poderTotal()

  override method energiaPerdida() = energiaMagica / 2

}


class MagoVeterano inherits Mago {

  override method esVencidoPor(mago) = resistenciaMagica * 1.5 < mago.poderTotal()

  override method energiaPerdida() = energiaMagica / 4

}

class MagoInmortal inherits Mago {

  override method esVencidoPor(mago) = false

}