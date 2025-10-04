
class Varita {
  const poderBase

  method poder(mago) = poderBase * if (mago.cantidadLetrasNombre().even()) 1.5 else 1
}

class Tunica {
  const poderBase

  method poder(mago) = mago.resistenciaMagica() * 2 + poderBase
}


class TunicaEpica inherits Tunica {
  override method poder(mago) = super(mago) + 10
}

class Amuleto { // Podría ser un objeto si se manipulan dentro de listas
  method poder(mago) = 200
}


object ojota {
  method poder(mago) = mago.cantidadLetrasNombre() * 10
}
